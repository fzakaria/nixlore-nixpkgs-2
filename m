From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backblaze: 2.0.2 -> 2.1.0
Date: Mon, 30 Nov 2020 01:11:34 +0000
Message-ID: <105390.rc532300577@nixpkgs.nixlore.dev>
In-Reply-To: <105390.patch.b7670b3b0888@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev> <105390.patch.b7670b3b0888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390#discussion_r532300577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "8RRirEEKjNo4wraoO1GiOQx9lSi671kctbVRsRq6KpI=";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +  checkInputs = [ nose ];
> +
> +  # Tests currently failing.
> +  doCheck = false;

```suggestion
  disabledTests = [
    "test_branding"
    "test_happy_path"
    "test_len"
  ];
```

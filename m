From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Wed, 02 Sep 2020 22:23:10 +0000
Message-ID: <96976.rc482534867@nixpkgs.nixlore.dev>
In-Reply-To: <96976.patch.4d7a17f844ce@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.patch.4d7a17f844ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r482534867
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo   = pname;
> +    rev    = "${version}";
> +    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
> +  };
> +
> +  checkPhase = "pytest";
> +
> +  checkInputs = [ pytest black ];

```suggestion
  checkInputs = [ pytestCheckHook black ];
```

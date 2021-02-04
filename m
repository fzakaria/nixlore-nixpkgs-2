From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyshark: init at 0.4.2.11
Date: Thu, 04 Feb 2021 21:51:31 +0000
Message-ID: <111729.rc570568199@nixpkgs.nixlore.dev>
In-Reply-To: <111729.patch.cf650ed8ce4f@nixpkgs.nixlore.dev>
References: <111729@nixpkgs.nixlore.dev> <111729.patch.cf650ed8ce4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111729#discussion_r570568199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    py
> +    lxml
> +  ];
> +
> +  preConfigure = "cd src";
> +  preCheck = "cd ..";

```suggestion
  preConfigure = ''
    cd src
  '';

  preCheck = ''
    cd ..
  '';
```

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quadprog: init at 0.1.11
Date: Sat, 17 Dec 2022 09:19:07 +0000
Message-ID: <206316.rc1051374390@nixpkgs.nixlore.dev>
In-Reply-To: <206316.patch.ab742f9d08cb@nixpkgs.nixlore.dev>
References: <206316@nixpkgs.nixlore.dev> <206316.patch.ab742f9d08cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206316#discussion_r1051374390
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quadprog/default.nix b/pkgs/development/python-modules/quadprog/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/quadprog/quadprog";

```suggestion
    homepage = "https://github.com/quadprog/quadprog";
    changelog = "https://github.com/quadprog/quadprog/releases/tag/v${version}";
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{abodepy,lomond}: init
Date: Sun, 04 Oct 2020 03:38:28 +0000
Message-ID: <99380.rc499202271@nixpkgs.nixlore.dev>
In-Reply-To: <99380.patch.51623fc40363@nixpkgs.nixlore.dev>
References: <99380@nixpkgs.nixlore.dev> <99380.patch.51623fc40363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99380#discussion_r499202271
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/abodepy/default.nix b/pkgs/development/python-modules/abodepy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ colorlog lomond requests ];
> +  checkInputs = [ pytestCheckHook requests-mock ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MisterWil/abodepy";
> +    description = "An Abode alarm Python library running on Python 3.";

```suggestion
    description = "An Abode alarm Python library running on Python 3";
```

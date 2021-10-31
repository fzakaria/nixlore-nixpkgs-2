From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:19:48 +0000
Message-ID: <142153.rc739810191@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739810191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -1,28 +1,70 @@
> [...]
> -    sha256 = "eea593cf466b9c126ce667f6d30503624ef24459f118c75594a69353b6c3d5fc";
> +    sha256 = "sha256-xB2E2zJYgahw6LcSnV7P2XL6QyPPd7cRmh0qIZZu5oE=";
>    };
>  
> -  checkInputs = [coverage ddt nose pyyaml requests testtools];
> +  checkInputs = [
> +    pytestCheckHook
> +    coverage

```suggestion
```

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wofi-emoji: 2022-08-19 -> 2023-06-19 officially maintained fork
Date: Tue, 05 Sep 2023 18:05:19 +0000
Message-ID: <253449.rc1316228252@nixpkgs.nixlore.dev>
In-Reply-To: <253449.patch.b9ad65da366e@nixpkgs.nixlore.dev>
References: <253449@nixpkgs.nixlore.dev> <253449.patch.b9ad65da366e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253449#discussion_r1316228252
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
> @@ -1,19 +1,18 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "dln";
> +    owner = "Zeioth";
>      repo = pname;
> -    rev = "c5ecb4f0f164aedb046f52b5eacac889609c8522";
> -    sha256 = "1wq276bhf9x24ds13b2dwa69cjnr207p6977hr4bsnczryg609rh";
> +    rev = "796d688b71ac9fa1e5b2c1b9a3fa11dba801b02b";
> +    sha256="sha256-HBsqekNuKqxaKaSeLboukLm4Lkg9JakPO7uN3Z8QBC8=";

```suggestion
    hash = "sha256-HBsqekNuKqxaKaSeLboukLm4Lkg9JakPO7uN3Z8QBC8=";
```

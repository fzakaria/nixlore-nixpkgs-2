From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Tue, 16 May 2023 11:53:16 +0000
Message-ID: <220687.rc1195047924@nixpkgs.nixlore.dev>
In-Reply-To: <220687.patch.f7191497332e@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.patch.f7191497332e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1195047924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sharness/default.nix b/pkgs/development/libraries/sharness/default.nix
> @@ -6,15 +6,15 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "chriscool";
> -    repo = pname;
> -    rev = "3f238a740156dd2082f4bd60ced205e05894d367"; # 2020-12-09
> -    sha256 = "FCYskpIqkrpNaWCi2LkhEkiow4/rXLe+lfEWNUthLUg=";
> +    owner = "felipec";
> +    repo = "sharness";
> +    rev = "v1.2.0";

```suggestion
    rev = "v${finalAttrs.version}";
```

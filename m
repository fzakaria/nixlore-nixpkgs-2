From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnlfmt: 0.2.1 -> 0.2.2
Date: Sun, 03 Oct 2021 15:53:51 +0000
Message-ID: <140381.rc720848229@nixpkgs.nixlore.dev>
In-Reply-To: <140381.patch.414ddabcb322@nixpkgs.nixlore.dev>
References: <140381@nixpkgs.nixlore.dev> <140381.patch.414ddabcb322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140381#discussion_r720848229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
> @@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://git.sr.ht/~technomancy/fnlfmt";
>      license = licenses.lgpl3Plus;
>      platforms = lua.meta.platforms;
> -    maintainers = [ maintainers.gpanders ];
> +    maintainers = [ maintainers.gpanders maintainers.chiroptical ];

```suggestion
    maintainers = with maintainers; [ gpanders chiroptical ];
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: add meta.mainProgram to less package
Date: Mon, 18 Sep 2023 22:17:19 +0000
Message-ID: <255980.rc1329334668@nixpkgs.nixlore.dev>
In-Reply-To: <255980.patch.eb89ebaa823d@nixpkgs.nixlore.dev>
References: <255980@nixpkgs.nixlore.dev> <255980.patch.eb89ebaa823d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255980#discussion_r1329334668
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
> @@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ eelco dtzWill ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "less";
```

**Do not** parameterize pname.

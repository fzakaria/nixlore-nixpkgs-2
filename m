From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lsd2dsl:_0.5.2_=E2=86=92_0.5.4?=
Date: Thu, 19 Aug 2021 19:33:43 +0000
Message-ID: <134364.rc692424276@nixpkgs.nixlore.dev>
In-Reply-To: <134364.patch.41e124f03360@nixpkgs.nixlore.dev>
References: <134364@nixpkgs.nixlore.dev> <134364.patch.41e124f03360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134364#discussion_r692424276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lsd2dsl/default.nix b/pkgs/applications/misc/lsd2dsl/default.nix
> @@ -33,6 +44,6 @@ mkDerivation rec {
>      '';
>      license = licenses.mit;
>      maintainers = with maintainers; [ sikmir ];
> -    platforms = with platforms; linux ++ darwin;
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```

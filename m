From: "albertchae" <albertchae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcrq: 0.1.1 -> 0.1.2
Date: Sat, 26 Aug 2023 18:33:04 +0000
Message-ID: <251628.rc1306531041@nixpkgs.nixlore.dev>
In-Reply-To: <251628.patch.72a282bbd93a@nixpkgs.nixlore.dev>
References: <251628@nixpkgs.nixlore.dev> <251628.patch.72a282bbd93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251628#discussion_r1306531041
X-GitHub-Login: albertchae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -23,6 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://librecast.net/lcrq.html";
>      license = [ lib.licenses.gpl2 lib.licenses.gpl3 ];
>      maintainers = with lib.maintainers; [ albertchae aynish DMills27 jasonodoom jleightcap ];
> -    platforms = lib.platforms.gnu;
> +    platforms = lib.platforms.unix;

Just calling out that the bump to `0.1.2` fixes darwin support, so we can change the platform now.

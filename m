From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: 0.3.1 -> 0.3.3
Date: Fri, 09 Dec 2022 06:21:27 +0000
Message-ID: <205000.rc1044124673@nixpkgs.nixlore.dev>
In-Reply-To: <205000.patch.dad9a896c9b7@nixpkgs.nixlore.dev>
References: <205000@nixpkgs.nixlore.dev> <205000.patch.dad9a896c9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205000#discussion_r1044124673
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -26,7 +26,8 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "Ccache with Cloud Storage";
>      homepage = "https://github.com/mozilla/sccache";
> -    maintainers = with maintainers; [ doronbehar ];
> +    changelog = "https://github.com/mozilla/sccache/releases/tag/v${version}";
> +    maintainers = with maintainers; [ doronbehar figsoda ];

Thanks for joining the maintenance!

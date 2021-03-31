From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:50:32 +0000
Message-ID: <118172.rc605243579@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.88b18be56df0@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.88b18be56df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -71,5 +71,6 @@ buildGoModule rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ Br1ght0ne ma27 zowoq ];
>      platforms = platforms.unix;
> +    changelog = "https://raw.githubusercontent.com/junegunn/fzf/${version}/CHANGELOG.md";

Please link github.com.

From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fzf-fish: 9.3 -> 9.7
Date: Mon, 03 Apr 2023 12:43:23 +0000
Message-ID: <224441.rc1155911596@nixpkgs.nixlore.dev>
In-Reply-To: <224441.patch.f95d6c4cc2db@nixpkgs.nixlore.dev>
References: <224441@nixpkgs.nixlore.dev> <224441.patch.f95d6c4cc2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224441#discussion_r1155911596
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
> @@ -35,6 +39,6 @@ buildFishPlugin rec {
>      description = "Augment your fish command line with fzf key bindings";
>      homepage = "https://github.com/PatrickF1/fzf.fish";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ pacien ];
> +    maintainers = with maintainers; [ pacien natsukium ];

Please split the maintainer addition into a separate commit.

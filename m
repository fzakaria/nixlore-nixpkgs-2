From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdevil: fix build with new ddcutil [blocks nixos-unstable]
Date: Mon, 29 Jun 2020 11:24:00 +0000
Message-ID: <91676.rc446895700@nixpkgs.nixlore.dev>
In-Reply-To: <91676.rc446579640@nixpkgs.nixlore.dev>
References: <91676@nixpkgs.nixlore.dev> <91676.rc446579640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91676#discussion_r446895700
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/powerdevil.nix b/pkgs/desktops/plasma-5/powerdevil.nix
> @@ -18,4 +18,10 @@ mkDerivation {
>    cmakeFlags = [
>      "-DHAVE_DDCUTIL=On"
>    ];
> +  patches = [
> +    # This fixes an issue where 'DDCA_Feature_List*' cannot be converted to
> +    # 'DDCA_Feature_List'.
> +    # This can probably be dropped on next update, maybe.

Great, please link the bug here as a comment over the patch, then we're ready go to!

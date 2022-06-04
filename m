From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: set `sourceProvenance` for packages containing downloaded jars
Date: Sat, 04 Jun 2022 20:40:41 +0000
Message-ID: <176278.rc889613436@nixpkgs.nixlore.dev>
In-Reply-To: <176278.rc889606680@nixpkgs.nixlore.dev>
References: <176278@nixpkgs.nixlore.dev> <176278.rc889606680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176278#discussion_r889613436
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -108,6 +108,7 @@ rec {
>      meta = with lib; {
>        homepage = "https://github.com/tobiasmelcher/EclipseAceJump";
>        description = "Provides fast jumps to text based on initial letter";
> +      sourceProvenance = with sourceTypes; [ binaryBytecode ];

I think some people might find that to be surprising behaviour.

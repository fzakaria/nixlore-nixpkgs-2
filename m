From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Sun, 18 Sep 2022 21:51:58 +0000
Message-ID: <191826.rc973779964@nixpkgs.nixlore.dev>
In-Reply-To: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev> <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#discussion_r973779964
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --set PATH ${lib.makeBinPath [
> +        php
> +        ncurses
> +        coreutils
> +        xclip
> +      ]}
> +  '';
> +

You likely need to add yourself to the maintainers list. 

https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

You should do this in a separate commit.

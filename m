From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sun, 24 Oct 2021 14:15:06 +0000
Message-ID: <141189.rc735125240@nixpkgs.nixlore.dev>
In-Reply-To: <141189.patch.03857732e941@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.patch.03857732e941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r735125240
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -85,52 +85,74 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> +                room_id = tmp.room_id
> +                irc.send(b"JOIN #test\n")
> +
> +                # plenty of time for the joins to happen
> +                sleep(10)
> +
> +                # Exchange messages
> +                print("xpcv")

What does xpcv mean?

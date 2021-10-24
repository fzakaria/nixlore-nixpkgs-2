From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sun, 24 Oct 2021 14:18:11 +0000
Message-ID: <141189.rc735125615@nixpkgs.nixlore.dev>
In-Reply-To: <141189.patch.03857732e941@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.patch.03857732e941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r735125615
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -156,7 +178,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>            homeserver.wait_for_open_port(8448)
>  
>        with subtest("ensure messages can be exchanged"):
> -          client.succeed("do_test")
> +          client.log("tpyv")

What is this log message?

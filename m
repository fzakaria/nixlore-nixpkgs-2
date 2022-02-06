From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: Fix path to telnet
Date: Sun, 06 Feb 2022 11:26:38 +0000
Message-ID: <158341.rc800165272@nixpkgs.nixlore.dev>
In-Reply-To: <158341.patch.7c2b52b8e490@nixpkgs.nixlore.dev>
References: <158341@nixpkgs.nixlore.dev> <158341.patch.7c2b52b8e490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158341#discussion_r800165272
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -24,7 +24,7 @@ let
>  
>        # mn errors out without a telnet binary
>        # pkgs.telnet brings an undesired ifconfig into PATH see #43105

Doesn't the comment also need to be fixed?

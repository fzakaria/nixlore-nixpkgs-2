From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergochat: init at 2.9.1 (+ module/test)
Date: Sat, 15 Jan 2022 12:14:52 +0000
Message-ID: <154805.rc785302354@nixpkgs.nixlore.dev>
In-Reply-To: <154805.rc785301344@nixpkgs.nixlore.dev>
References: <154805@nixpkgs.nixlore.dev> <154805.rc785301344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154805#discussion_r785302354
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/ergochat/default.nix b/pkgs/servers/irc/ergochat/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGo117Module, fetchFromGitHub, lib, nixosTests }:
> +
> +buildGo117Module rec {
> +  pname = "ergo";

alright, just thought that maybe `nix-env -i` would be conused then (but who uses that anyway)

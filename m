From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 11:35:12 +0000
Message-ID: <92782.rc563278605@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493418@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563278605
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, c-ares, cmake, libwebsockets_3_2, openssl }:

I have added a comment to the top of the `mosquitto.nix` file as I think that makes the most sense. If you disagree please unresolve this conversation.

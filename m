From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passphrase2pgp: init at 1.1.0
Date: Sun, 07 Mar 2021 14:13:33 +0000
Message-ID: <115263.rc589036175@nixpkgs.nixlore.dev>
In-Reply-To: <115263.rc588915975@nixpkgs.nixlore.dev>
References: <115263@nixpkgs.nixlore.dev> <115263.rc588915975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115263#discussion_r589036175
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passphrase2pgp/default.nix b/pkgs/tools/security/passphrase2pgp/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, pandoc, buildGoModule, fetchFromGitHub }:

Right. I thought about generating html, but after that decided against.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libei: init at 1.0.0rc1
Date: Thu, 18 May 2023 10:57:30 +0000
Message-ID: <232421.rc1197682769@nixpkgs.nixlore.dev>
In-Reply-To: <232421.patch.82c4820ee7a9@nixpkgs.nixlore.dev>
References: <232421@nixpkgs.nixlore.dev> <232421.patch.82c4820ee7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232421#discussion_r1197682769
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libei/default.nix b/pkgs/development/libraries/libei/default.nix
> @@ -0,0 +1,53 @@
> +{ attr

This is merely stylistical and therefore optional (_pero no mucho_):

The most typical order is
lib, stdenv, fetchers, and the others in asciibetical order (yea, uppercase SDL goes first.)

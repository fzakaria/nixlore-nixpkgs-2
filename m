From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 04 May 2021 17:46:30 +0000
Message-ID: <121714.rc625983029@nixpkgs.nixlore.dev>
In-Reply-To: <121714.rc625961703@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev> <121714.rc625961703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#discussion_r625983029
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tnat64/default.nix b/pkgs/tools/networking/tnat64/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook }:

It's fine if there are only so few

From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0.3253 -> 0.0.3410
Date: Tue, 29 Aug 2023 19:01:09 +0000
Message-ID: <252133.rc1309241900@nixpkgs.nixlore.dev>
In-Reply-To: <252133.patch.87d5130b5e68@nixpkgs.nixlore.dev>
References: <252133@nixpkgs.nixlore.dev> <252133.patch.87d5130b5e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252133#discussion_r1309241900
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/verible/default.nix b/pkgs/development/tools/language-servers/verible/default.nix
> @@ -1,11 +1,11 @@
> -{ lib

The nix convention for these is to go in the order they appear in the file, with exception of `lib` that goes first: https://ryantm.github.io/nixpkgs/contributing/coding-conventions/

From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Tue, 30 Mar 2021 17:38:38 +0000
Message-ID: <118007.rc604302461@nixpkgs.nixlore.dev>
In-Reply-To: <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r604302461
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, llvmPackages, linuxHeaders, sqlite }:

Why is linuxHeaders needed?

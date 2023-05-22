From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ronin: init at 2.0.1
Date: Mon, 22 May 2023 04:19:36 +0000
Message-ID: <224580.rc1199938832@nixpkgs.nixlore.dev>
In-Reply-To: <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
References: <224580@nixpkgs.nixlore.dev> <224580.patch.eeefa71db439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224580#discussion_r1199938832
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -0,0 +1,25 @@
> +{ pkgs, lib, bundlerApp }:
> +
> +bundlerApp {
> +  pname = "ronin";
> +  gemdir = ./.;
> +  # ronin-rb requires ruby >= 3.0
> +  ruby = pkgs.ruby_3_1;

Ruby 3.1 is the default
```suggestion
{ lib, bundlerApp }:

bundlerApp {
  pname = "ronin";
  gemdir = ./.;
```

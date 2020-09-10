From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: remove hsmagick
Date: Thu, 10 Sep 2020 01:23:07 +0000
Message-ID: <97588.rc486007748@nixpkgs.nixlore.dev>
In-Reply-To: <97588.rc485994430@nixpkgs.nixlore.dev>
References: <97588@nixpkgs.nixlore.dev> <97588.rc485994430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97588#discussion_r486007748
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -6499,7 +6499,6 @@ broken-packages:
>    - hslogger-template
>    - hslogstash
>    - hsluv-haskell
> -  - hsmagick

When evaluating nixpkgs, I don't _think_ it will throw an error for jasper missing.  If it does throw an error, I imagine it will get fixed up before `haskell-updates` is merged into `master`.

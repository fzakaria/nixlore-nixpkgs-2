From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Thu, 06 Jan 2022 10:47:10 +0000
Message-ID: <153590.rc779460154@nixpkgs.nixlore.dev>
In-Reply-To: <153590.rc779054590@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.rc779054590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r779460154
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
> @@ -0,0 +1,43 @@
> +{ lib, thunderbird, sequoia-octopus-librnp }:
> +let
> +  originalPackage = thunderbird;
> +
> +  # We use `overrideAttrs` instead of defining a new `mkDerivation` to keep
> +  # the original package's `output`, `passthru`, and so on.
> +  thunderbird-sequoia = originalPackage.overrideAttrs (old: rec {

ah sure, didn't think of that :)

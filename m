From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 18 Jun 2024 12:13:22 +0000
Message-ID: <214195.rc1644363240@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268091@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644363240
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,188 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, segger-jlink
> +, config
> +, acceptLicense ? config.segger-systemview.acceptLicense or false

Thanks for pointing this out, SystemView indeed has no pre-download license agreement. I have updates the PR accordingly, now no extra confirmation is required.

From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:37:51 +0000
Message-ID: <131110.rc676666305@nixpkgs.nixlore.dev>
In-Reply-To: <131110.rc676663412@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.rc676663412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676666305
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, hlsEncryptedSupport ? true
> +, installShellFiles, makeWrapper }:
> +
> +buildPythonPackage rec {
> +  pname = "yt-dlp";
> +  # The websites yt-dlp deals with are a very moving target. That means that
> +  # downloads break constantly. Because of that, updates should always be backported
> +  # to the latest stable release.

It's a fork so I just copied it

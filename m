From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dspdfviewer: init at 1.15.1
Date: Wed, 18 Oct 2023 21:32:29 +0000
Message-ID: <221152.rc1364564491@nixpkgs.nixlore.dev>
In-Reply-To: <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
References: <221152@nixpkgs.nixlore.dev> <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221152#discussion_r1364564491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/dspdfviewer/default.nix b/pkgs/applications/office/dspdfviewer/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv

It's very uncommon to put `stdenv` first. Many people recommend using `lib` first, and `stdenv` afterwards.

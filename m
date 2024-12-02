From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zhixi: init at 2.1.3.1
Date: Mon, 02 Dec 2024 05:36:21 +0000
Message-ID: <258760.rc1865252077@nixpkgs.nixlore.dev>
In-Reply-To: <258760.patch.03c2d885bb34@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev> <258760.patch.03c2d885bb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760#discussion_r1865252077
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zh/zhixi/package.nix b/pkgs/by-name/zh/zhixi/package.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, dpkg
> +, makeWrapper
> +, electron_25

Electron 25 was removed some time ago.

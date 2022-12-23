From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 23 Dec 2022 06:26:41 +0000
Message-ID: <205376.rc1056073529@nixpkgs.nixlore.dev>
In-Reply-To: <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1056073529
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, glibc
> +, static ? stdenv.hostPlatform.isStatic

You can do stdenv.hostPlatform.isStatic inline. I don't see the value for this parameter.

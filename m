From: "LongerHV" <LongerHV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: init at 4.36.2
Date: Wed, 06 Jul 2022 20:28:12 +0000
Message-ID: <180381.rc915228622@nixpkgs.nixlore.dev>
In-Reply-To: <180381.rc915220911@nixpkgs.nixlore.dev>
References: <180381@nixpkgs.nixlore.dev> <180381.rc915220911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180381#discussion_r915228622
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchzip, autoPatchelfHook, ... }:
> +
> +let
> +  pname = "authelia";

Good idea, should I do it here or in all-packages.nix?

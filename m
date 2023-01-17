From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resgate: init at 1.7.5
Date: Tue, 17 Jan 2023 13:34:04 +0000
Message-ID: <211061.rc1072214161@nixpkgs.nixlore.dev>
In-Reply-To: <211061.patch.496db77f2be6@nixpkgs.nixlore.dev>
References: <211061@nixpkgs.nixlore.dev> <211061.patch.496db77f2be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211061#discussion_r1072214161
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/resgate/default.nix b/pkgs/servers/resgate/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, nixosTests

It does not seem to be used, did you want to add some sort of `testVersion` as this is a Go binary?

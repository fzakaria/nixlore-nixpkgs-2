From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gotosocial: init at 0.7.0
Date: Fri, 17 Feb 2023 10:44:14 +0000
Message-ID: <202110.rc1109610835@nixpkgs.nixlore.dev>
In-Reply-To: <202110.patch.0e0c87d4dbd8@nixpkgs.nixlore.dev>
References: <202110@nixpkgs.nixlore.dev> <202110.patch.0e0c87d4dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202110#discussion_r1109610835
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, stdenv
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "gotosocial";
> +  version = "0.5.2";

Upstream has meanwhile published 0.7.0

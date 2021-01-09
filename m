From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 23:38:44 +0000
Message-ID: <108835.rc554486493@nixpkgs.nixlore.dev>
In-Reply-To: <108835.rc554444123@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.rc554444123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554486493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +, wine
> +, boost
> +, libxcb
> +}:
> +
> +let
> +  # Derived from subprojects/bitsery.wrap
> +  bitsery = rec {

Yeah probably for now.

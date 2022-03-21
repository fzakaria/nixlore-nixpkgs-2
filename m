From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Mon, 21 Mar 2022 20:17:45 +0000
Message-ID: <131475.rc831507600@nixpkgs.nixlore.dev>
In-Reply-To: <131475.rc831501656@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.rc831501656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r831507600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  nodeDependencies = (evccNodePackages.shell.override (old: {
> +    inherit src;
> +  })).nodeDependencies;
> +in
> +buildGoModule rec {
> +  pname = "evcc";
> +  version = "";

Funny. Ran the update script, ran the tests, did the commit and didn't look at the changes.

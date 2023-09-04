From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Mon, 04 Sep 2023 20:41:27 +0000
Message-ID: <252418.rc1315193866@nixpkgs.nixlore.dev>
In-Reply-To: <252418.rc1313659827@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev> <252418.rc1313659827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#discussion_r1315193866
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo-rs/default.nix b/pkgs/tools/security/sudo-rs/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sudo-rs";
> +  version = "0.2.0";
> +
> +  src = fetchCrate {

I guess I could switch that around (again).  I merely assumed upstream's release artifacts would be more-closely scrutinized, as other distros would likely use them.

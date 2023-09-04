From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Mon, 04 Sep 2023 20:50:43 +0000
Message-ID: <252418.rc1315196256@nixpkgs.nixlore.dev>
In-Reply-To: <252418.rc1313659827@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev> <252418.rc1313659827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#discussion_r1315196256
X-GitHub-Login: happysalada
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

fetchCrate is definitely harder for anyone to inspect, but if you don't feel like doing it, it can be done sometimes later or never, I don't think it's a big deal.

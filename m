From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Sun, 18 Jun 2023 13:29:28 +0000
Message-ID: <237664.rc1233292788@nixpkgs.nixlore.dev>
In-Reply-To: <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev> <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#discussion_r1233292788
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rio";
> +  version = "0.0.6.1-unstable-2023-06-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "raphamorim";
> +    repo = "rio";
> +    rev = "fe44ac3a06cffa56c220688821c8e8eb1cad69b7";

Before doing the next push please bump the commit to the latest commit

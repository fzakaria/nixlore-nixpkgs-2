From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sun, 27 Aug 2023 04:43:49 +0000
Message-ID: <251557.rc1306598703@nixpkgs.nixlore.dev>
In-Reply-To: <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev> <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#discussion_r1306598703
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "5.5.4";
> +
> +  src = fetchurl {
> +    inherit sha256;
> +    url = "https://github.com/aspect-build/aspect-cli/releases/download/${version}/aspect-${platform}";
> +  };
> +
> +  phases = [ "installPhase" ];

Disabling phases like this is [kinda illegal](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages)

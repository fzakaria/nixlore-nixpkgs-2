From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faas-cli: init at 0.13.13
Date: Thu, 21 Oct 2021 21:40:03 +0000
Message-ID: <137102.rc734065132@nixpkgs.nixlore.dev>
In-Reply-To: <137102.patch.7588cd14813c@nixpkgs.nixlore.dev>
References: <137102@nixpkgs.nixlore.dev> <137102.patch.7588cd14813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137102#discussion_r734065132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "armv7l" = "armhf";
> +    }.${cpuName} or cpuName;
> +in
> +buildGoModule rec {
> +  pname = "faas-cli";
> +  # When updating version change rev.
> +  version = "0.13.13";
> +  rev = "72816d486cf76c3089b915dfb0b66b85cf096634";

We don't really need this.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faas-cli: init at 0.13.13
Date: Thu, 21 Oct 2021 21:40:17 +0000
Message-ID: <137102.rc734065249@nixpkgs.nixlore.dev>
In-Reply-To: <137102.patch.7588cd14813c@nixpkgs.nixlore.dev>
References: <137102@nixpkgs.nixlore.dev> <137102.patch.7588cd14813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137102#discussion_r734065249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/openfaas/faas-cli/version.GitCommit=${rev}"

This can be cheated and be set to the default or just the tag.

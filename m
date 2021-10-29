From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faas-cli: init at 0.13.13
Date: Fri, 29 Oct 2021 09:57:54 +0000
Message-ID: <137102.rc739100032@nixpkgs.nixlore.dev>
In-Reply-To: <137102.rc734065249@nixpkgs.nixlore.dev>
References: <137102@nixpkgs.nixlore.dev> <137102.rc734065249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137102#discussion_r739100032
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

Sadly there is not really a better way at the moment. Please make sure to update the rev when updating.

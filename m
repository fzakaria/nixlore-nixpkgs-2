From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.0.2 -> 8.0.3
Date: Fri, 18 Jun 2021 18:17:36 +0000
Message-ID: <127376.rc654608341@nixpkgs.nixlore.dev>
In-Reply-To: <127376.patch.ae541afbf9da@nixpkgs.nixlore.dev>
References: <127376@nixpkgs.nixlore.dev> <127376.patch.ae541afbf9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127376#discussion_r654608341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -2,33 +2,24 @@
> [...]
> +    sha256 = "sha256-2x0FhKinrXAFenJcUDh4Q3RJNBrqixKBNZT7BZNNOj8=";
>    };
>  
>    vendorSha256 = "sha256-x7sSVIim/TOhMTbnRK/fpgxiSRSO8KwGILTE2i1gU3U=";
>  
> -  patches = [
> -    # https://github.com/grafana/grafana/pull/35635 (fixes declarative plugins for us)
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

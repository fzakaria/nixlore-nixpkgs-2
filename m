From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules: add auth-a2aclr
Date: Thu, 20 Jan 2022 00:30:46 +0000
Message-ID: <134332.rc788255952@nixpkgs.nixlore.dev>
In-Reply-To: <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
References: <134332@nixpkgs.nixlore.dev> <134332.patch.f5bbf7c66ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134332#discussion_r788255952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -33,6 +33,29 @@ in
> [...]
> +      repo = "nginx-auth-a2aclr";
> +      rev = "bbabf9480bb2b40ac581551883a18dfa6522dd63";
> +      sha256 = "sha256-h2LgMhreCgod+H/bNQzY9BvqG9ezkwikwWB3T6gHH04=";
> +    };
> +    inputs = [
> +      (pkgs.arpa2common.overrideAttrs
> +        (old: rec {
> +          version = "0.7.1";

That version is two years old. Can't we use a newer one?

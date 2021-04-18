From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 14:07:04 +0000
Message-ID: <119172.rc615404082@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc615362388@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc615362388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r615404082
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +  '';
> +
> +  configureFlags = [
> +    "--enable-layout=NixOS"
> +    "--enable-experimental-plugins"
> +    (lib.enableFeature enableWCCP "wccp")
> +
> +    # the configure script can't auto-locate the following from buildInputs

Removed from `buildInputs`.

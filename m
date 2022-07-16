From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_smartmon: init at 1.0.1
Date: Sat, 16 Jul 2022 20:17:45 +0000
Message-ID: <181162.rc922717350@nixpkgs.nixlore.dev>
In-Reply-To: <181162.patch.7a5b32624216@nixpkgs.nixlore.dev>
References: <181162@nixpkgs.nixlore.dev> <181162.patch.7a5b32624216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181162#discussion_r922717350
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/smartmon.nix b/pkgs/servers/monitoring/nagios/plugins/smartmon.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "check_smartmon";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner  = "driehuis";
> +    repo   = "Nagios_check_smartmon";

I am not a fan of that tabulation, but I will ignore it. Otherwise, LGTM.

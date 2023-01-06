From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 19:54:36 +0000
Message-ID: <209192.rc1063738221@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063712165@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063712165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063738221
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +, udev
> +, xmlto
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cockpit";
> +  version = "282.1";
> +  enableParallelBuilding = true;

Sorry, why not keep it enabled?

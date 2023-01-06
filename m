From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 19:25:30 +0000
Message-ID: <209192.rc1063719589@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063712165@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063712165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063719589
X-GitHub-Login: lucasew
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

I will do this just before merge because it helps a lot to iterate faster

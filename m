From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 08 Jul 2022 00:59:48 +0000
Message-ID: <180469.rc916379127@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r916379127
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "authelia";
> +    repo = "authelia";
> +    rev = "v${version}";
> +    sha256 = "sha256-W0xkm/rsFLg34Amx4LuR21+2EsLVSGRa5D7VoM3THgw=";
> +  };
> +  vendorSha256 = "sha256-6EVEP7eIwW8rQIoV3N4qjr8HsS6+yTlD3Ox19Y8GL4w=";

Put a blank line here

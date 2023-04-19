From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-eid-app: init at 2.2.0
Date: Wed, 19 Apr 2023 07:50:24 +0000
Message-ID: <226942.rc1170955180@nixpkgs.nixlore.dev>
In-Reply-To: <226942.rc1170732554@nixpkgs.nixlore.dev>
References: <226942@nixpkgs.nixlore.dev> <226942.rc1170732554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226942#discussion_r1170955180
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/web-eid-app/default.nix b/pkgs/tools/security/web-eid-app/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gtest

Ah, thanks for the pointer -- GitHub code search doesn't recurse through submodules apparently...

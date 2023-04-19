From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] web-eid-app: init at 2.2.0
Date: Wed, 19 Apr 2023 02:15:35 +0000
Message-ID: <226942.rc1170735874@nixpkgs.nixlore.dev>
In-Reply-To: <226942.rc1170732554@nixpkgs.nixlore.dev>
References: <226942@nixpkgs.nixlore.dev> <226942.rc1170732554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226942#discussion_r1170735874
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

Actually, looking further I don't even see a reference to gtest in the code anymore, only in upstream's CI configuration. Could you double check if this is even needed?

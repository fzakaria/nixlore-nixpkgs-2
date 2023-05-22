From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 17:57:30 +0000
Message-ID: <217428.rc1200851111@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200851111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -59,7 +59,7 @@ rec {
>  
>      isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
>      isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
> -    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];
> +    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox isEmscripten ];

I highly doubt this is unix

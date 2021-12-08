From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0.2 -> 95.0
Date: Wed, 08 Dec 2021 16:01:49 +0000
Message-ID: <149590.rc765002314@nixpkgs.nixlore.dev>
In-Reply-To: <149590.rc764757250@nixpkgs.nixlore.dev>
References: <149590@nixpkgs.nixlore.dev> <149590.rc764757250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149590#discussion_r765002314
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -297,6 +292,7 @@ buildStdenv.mkDerivation ({
>    ++ lib.optionals enableDebugSymbols [ "--disable-strip" "--disable-install-strip" ]
>  
>    ++ lib.optional enableOfficialBranding "--enable-official-branding"
> +  ++ lib.optional (lib.versionAtLeast version "95") "--without-wasm-sandboxed-libraries"

I tried hacking on this today a bit but can't figure out what's happening. I can't even eval the pkg in order to update it.

From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 06 Feb 2022 09:35:59 +0000
Message-ID: <131891.rc800152886@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc800056059@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc800056059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r800152886
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "CFBundleExecutable" = name;
> +    "CFBundleIconFile" = "${name}.icns";
> +    "CFBundleIdentifier" = "org.nixos.${name}";
> +    "CFBundleInfoDictionaryVersion" = "6.0";
> +    "CFBundleName" = name;
> +    "CFBundlePackageType" = "APPL";
> +    "CFBundleShortVersionString" = version;
> +    "CFBundleSignature" = "???";

I didn't know that.  Is there a way that we can calculate this signature?

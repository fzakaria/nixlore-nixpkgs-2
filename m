From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 16:41:16 +0000
Message-ID: <161003.rc813092760@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.30a09ae9ac11@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.30a09ae9ac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813092760
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -4,33 +4,33 @@ let
> [...]
>      CFBundleName = "$name";
>      CFBundlePackageType = "APPL";
>      CFBundleSignature = "???";
>    };
> -
> -# The generation of the CFBundleIconFiles array is a bit of a hack, since we
> -# will always end up with an empty first element (<string></string>) but macOS
> -# appears to ignore this which allows us to use the nix PList generator.

Great stuff.  Glad to be rid of this horrible hack!

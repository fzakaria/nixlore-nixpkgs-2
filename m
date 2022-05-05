From: "jslll135" <jslll135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.5.0-beta.1
Date: Thu, 05 May 2022 07:22:14 +0000
Message-ID: <169326.rc865618014@nixpkgs.nixlore.dev>
In-Reply-To: <169326.rc862653982@nixpkgs.nixlore.dev>
References: <169326@nixpkgs.nixlore.dev> <169326.rc862653982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169326#discussion_r865618014
X-GitHub-Login: jslll135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +      cargoHash = "sha256-NutGGc+xXJ8CDkBXSlE0r5O19q/epmoNSUvrOXmlNKA=";
> +    };
> +
> +    gephgui-wry = rustPlatform.buildRustPackage rec {
> +      pname = "gephgui-wry";
> +      version = "2c9f681a003e78583f4846abe9a6085098717a9f";
> +

Done.

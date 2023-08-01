From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyfmt: init at 0.8.1
Date: Tue, 01 Aug 2023 02:05:03 +0000
Message-ID: <215651.rc1280039981@nixpkgs.nixlore.dev>
In-Reply-To: <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
References: <215651@nixpkgs.nixlore.dev> <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215651#discussion_r1280039981
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rubyfmt/default.nix b/pkgs/development/tools/rubyfmt/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, libxcrypt
> +, Foundation
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rubyfmt";
> +  version = "0.8.1";

0.9.5 is out, but no need to delay merging this

From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-twirpy: init at 0.07
Date: Fri, 28 Jul 2023 20:13:15 +0000
Message-ID: <198268.rc1278044934@nixpkgs.nixlore.dev>
In-Reply-To: <198268.patch.f190726a7c6e@nixpkgs.nixlore.dev>
References: <198268@nixpkgs.nixlore.dev> <198268.patch.f190726a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198268#discussion_r1278044934
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-twirpy/default.nix b/pkgs/development/tools/protoc-gen-twirpy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorSha256 = "sha256-GLEzOSsa3sbjnHAPilvCDIw/Ba5KXWH0jtcFmI9gKlQ=";
> +
> +  sourceRoot = "${src.name}/protoc-gen-twirpy";
> +
> +  meta = with lib; {
> +    description = "Python implementation of Twirp RPC framework (supports Twirp Wire Protocol v7)";
> +    homepage = https://github.com/verloop/twirpy;

This needs to be a string.

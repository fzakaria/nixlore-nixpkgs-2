From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'wasm32-unknown' to known targets
Date: Sun, 14 Jun 2020 03:20:29 +0000
Message-ID: <90223.rc439787654@nixpkgs.nixlore.dev>
In-Reply-To: <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
References: <90223@nixpkgs.nixlore.dev> <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223#discussion_r439787654
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -342,6 +343,7 @@ rec {
>      uclibceabihf = { float = "soft"; };
>      uclibceabi   = { float = "hard"; };
>      uclibc       = {};
> +    wasm = {};

I don't think we need this? this would be for e.g. `wasm32-unknown-none-wasm`.

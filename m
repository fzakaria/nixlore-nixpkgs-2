From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'wasm32-unknown' to known targets
Date: Sat, 13 Jun 2020 14:25:27 +0000
Message-ID: <90223.rc439742901@nixpkgs.nixlore.dev>
In-Reply-To: <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
References: <90223@nixpkgs.nixlore.dev> <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223#discussion_r439742901
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -71,6 +73,7 @@ in {
>    wasi    = filterDoubles predicates.isWasi;
>    windows = filterDoubles predicates.isWindows;
>    genode  = filterDoubles predicates.isGenode;
> +  wasm    = filterDoubles predicates.isWasm;

This should go up above with the CPU arches

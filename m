From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 13 Feb 2023 11:48:51 +0000
Message-ID: <186276.rc1104363620@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc1104279493@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc1104279493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1104363620
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -683,6 +683,7 @@ in {
>    terminal-emulators = handleTest ./terminal-emulators.nix {};
>    tiddlywiki = handleTest ./tiddlywiki.nix {};
>    tigervnc = handleTest ./tigervnc.nix {};
> +  timescaledb = handleTest ./timescaledb.nix {};

There was no test for timescaledb already, so this test is a very minimal test for both things, timescaledb and timescaledb-toolkit.
But I am not attached to the name. I will go ahead and change this.

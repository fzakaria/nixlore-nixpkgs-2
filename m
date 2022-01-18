From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reordering expressions
Date: Tue, 18 Jan 2022 17:28:32 +0000
Message-ID: <155263.rc786994049@nixpkgs.nixlore.dev>
In-Reply-To: <155263.rc786331744@nixpkgs.nixlore.dev>
References: <155263@nixpkgs.nixlore.dev> <155263.rc786331744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155263#discussion_r786994049
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/run.nix b/pkgs/games/npush/run.nix
> @@ -0,0 +1,39 @@
> +{ runtimeShell
> +, symlinkJoin
> +, writeTextFile
> +, npush
> +}:
> +
> +let
> +  runScript = writeTextFile {

Yes, but I think `writeTextFile` is more clear. I always forget the meaning and position of the variables...

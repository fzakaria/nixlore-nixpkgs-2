From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reordering expressions
Date: Mon, 17 Jan 2022 23:33:02 +0000
Message-ID: <155263.rc786331744@nixpkgs.nixlore.dev>
In-Reply-To: <155263@nixpkgs.nixlore.dev>
References: <155263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155263#discussion_r786331744
X-GitHub-Login: IvarWithoutBones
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

Could this maybe use `writeShellScriptBin`?

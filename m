From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npush: init at 0.7
Date: Wed, 19 Jan 2022 11:55:37 +0000
Message-ID: <155501.rc787672707@nixpkgs.nixlore.dev>
In-Reply-To: <155501.rc787018552@nixpkgs.nixlore.dev>
References: <155501@nixpkgs.nixlore.dev> <155501.rc787018552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155501#discussion_r787672707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/run.nix b/pkgs/games/npush/run.nix
> @@ -0,0 +1,39 @@
> [...]
> +, npush
> +}:
> +
> +let
> +  runScript = writeTextFile {
> +    name = "run-npush";
> +    text = ''
> +      #!${runtimeShell}

As I have seen, this is not the expected syntax of `writeShellScriptBin`. 

I will fix this nonetheless

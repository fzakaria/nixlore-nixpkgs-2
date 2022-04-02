From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: 0.5.9.1 -> 0.5.10
Date: Sat, 02 Apr 2022 22:59:54 +0000
Message-ID: <166969.rc841128622@nixpkgs.nixlore.dev>
In-Reply-To: <166969.patch.5e57c80990bf@nixpkgs.nixlore.dev>
References: <166969@nixpkgs.nixlore.dev> <166969.patch.5e57c80990bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166969#discussion_r841128622
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -103,12 +105,14 @@ buildPythonApplication rec {
> [...]
> +    python_magic
>    ] ++ gstDeps;
>  
>    propagatedBuildInputs = [
>      evdev
>      distro
>      lxml
> +    nose2

`nose2` is a testing dependency so this should be moved there and `nose` removed

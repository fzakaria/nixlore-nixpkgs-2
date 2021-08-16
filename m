From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: update version + bugfixes
Date: Mon, 16 Aug 2021 17:34:02 +0000
Message-ID: <134289.rc689729070@nixpkgs.nixlore.dev>
In-Reply-To: <134289.rc689671906@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev> <134289.rc689671906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289#discussion_r689729070
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -52,7 +52,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      gst-python
>      liblarch
> -  ] ++ [ steam-run-native ];
> +    patool
> +  ] ++ [
> +    steam-run-native
> +    xdg-utils
> +    pciutils

Yeah there might be additional packages missing. Before I picked up nothing worked at all. Just tested a small subset of functionality.
May I ask you to request a change. Since currently I've no real possibility to build that package based on staging.

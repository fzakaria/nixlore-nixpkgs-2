From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Wed, 17 Jun 2020 12:47:21 +0000
Message-ID: <90368.rc441517389@nixpkgs.nixlore.dev>
In-Reply-To: <90368.patch.fb7defb752c6@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.patch.fb7defb752c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r441517389
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -112,16 +112,10 @@ buildPythonApplication rec {
> [...]
> -  '';
> +  # Anki does not use setup.py
> +  dontBuild = true;
>  
>    postPatch = ''
> -    # Remove unused starter. We'll create our own, minimalistic,
> -    # starter.
> -    # rm anki/anki

Is this not relevant anymore?

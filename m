From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add config to passthru
Date: Tue, 20 Oct 2020 08:27:39 +0000
Message-ID: <101100.rc508307570@nixpkgs.nixlore.dev>
In-Reply-To: <101100.rc508286757@nixpkgs.nixlore.dev>
References: <101100@nixpkgs.nixlore.dev> <101100.rc508286757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101100#discussion_r508307570
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -181,7 +181,7 @@ let
>      preferLocalBuild = true;
>  
>      buildInputs = [makeWrapper];
> -    passthru = { unwrapped = neovim; };
> +    passthru = { unwrapped = neovim; inherit neovimrcFile; };

I renamed it to configFile.

From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: 20220308.1 -> 20220710
Date: Sat, 16 Jul 2022 18:37:04 +0000
Message-ID: <181741.rc922708728@nixpkgs.nixlore.dev>
In-Reply-To: <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
References: <181741@nixpkgs.nixlore.dev> <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181741#discussion_r922708728
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
> @@ -1,26 +1,30 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, nix-update-script

Leftover import, I don't think it's used.

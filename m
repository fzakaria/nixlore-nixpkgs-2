From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 11:58:43 +0000
Message-ID: <260006.rc1358165625@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358089340@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358089340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358165625
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +        # nice to have
> +        "mam"
> +        "ping"
> +        "register"
> +        "smacks"
> +        "time"
> +        "uptime"
> +        "version"

if i had to guess i would say at one point there were based on something like [this](https://github.com/bjc/prosody/blob/master/prosody.cfg.lua.dist)...? but all i did was preserve the existing behaviour of the module...

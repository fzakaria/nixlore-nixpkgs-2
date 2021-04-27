From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 27 Apr 2021 12:50:02 +0000
Message-ID: <120010.rc621176231@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc621162317@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc621162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r621176231
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,304 @@
> [...]
> +      description = "Sozu Daemon User";
> +      isSystemUser = true;
> +    };
> +
> +  };
> +
> +  meta = with lib; {
> +    maintainers = with maintainer; [ netcrns ];

> https://github.com/NixOS/nixpkgs/pull/120010#issuecomment-827008692
I've also removed myself from the maintainers-list, in favour of doing that [here](https://github.com/NixOS/nixpkgs/pull/120754), seeing as that PR will probably be merged before this one.

> https://github.com/NixOS/nixpkgs/pull/120754#issuecomment-826974445
Seeing as this PR should presumably be merged before the aforementioned one (we're waiting for sozu v0.12.0 to be released), I'll remove the commit from that and move it here. Would that be alright?

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Sat, 15 Jan 2022 00:37:18 +0000
Message-ID: <155020.rc785242458@nixpkgs.nixlore.dev>
In-Reply-To: <155020.patch.8a6cde914308@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev> <155020.patch.8a6cde914308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#discussion_r785242458
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,35 +1,89 @@
> [...]
> +          "https://dl-ptb.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
> +        sha256 = "0yphs65wpyr0ap6y24b0nbhq7sm02dg5c1yiym1fxjbynm1mdvqb";
> +      };
> +      canary = fetchurl {
> +        url =
> +          "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
> +        sha256 = "1jjbd9qllgcdpnfxg5alxpwl050vzg13rh17n638wha0vv4mjhyv";
> +      };

eventually we should get this to be generated as a json object. But that's for a different PR

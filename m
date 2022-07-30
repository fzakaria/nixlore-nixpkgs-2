From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 16:03:04 +0000
Message-ID: <167388.rc933852661@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933727593@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933727593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933852661
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,78 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  toLibconfig = { }:

> I also should not have implied I wanted you in particular to come up with an alternative.

I think not sleeping for >15.5 hours probably had something to do with my rather harsh reply. Sorry :P

Anyway I applied your patch and looked at the spec and it's actually pretty small which makes me understand why you wanted it to be complaint. I guess I just don't like the "user" phrasing. Sorry again.

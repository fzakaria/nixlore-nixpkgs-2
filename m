From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Sat, 25 Feb 2023 17:53:14 +0000
Message-ID: <218280.c1445169111@nixpkgs.nixlore.dev>
In-Reply-To: <218280@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#issuecomment-1445169111
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The prior configuration would look in the nix store for the config; this was never useful

Agreed, It could make sense if that would contain some sort of default/fall back values, but in this case it's justa bunch of example configurations.

> this resulted in admins of systems running either service needing to run the administration tools (pdns_control or rec_control) with an explicit config path, which was itself in the nix store, under an unpredictable (from the admin's perspective) path.

Yeah, this is very annoying.

> No release note was created, as I'm not sure whether this is considered a "significant" change

It's ok if it's backward compatible. At most I would mention that you don't need to specify the config anymore, which is an nice little improvement.

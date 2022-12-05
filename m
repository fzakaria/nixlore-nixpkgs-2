From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Mon, 05 Dec 2022 07:31:15 +0000
Message-ID: <203938.c1336862461@nixpkgs.nixlore.dev>
In-Reply-To: <203938@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#issuecomment-1336862461
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghuntley Thanks!, I will get in the changes a bit later today.

On backport: I am happy to have it backported, "open question", this will break people who has already upgraded and use headscale, what is NixOS's policy for that?

On adding all options: I am not against adding all options per sei, as I appreciate `search.nixos.org` a lot (Really I would love Nix to be _the way_ to configure headscale and the defacto standard). I like the way its documented and makes it discoverable. But I am worried about drift if I forget, or an option goes unnoticed by other maintainers. 

In any case, I do not have a strong opinion, and I'm happy to _try_ to keep it up to date, and with the new format, we allow passthrough of options so it should at least not block updates.

@Misterio77 @ghuntley @06kellyjac

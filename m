From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charybdis: support ziplinks by default
Date: Fri, 26 Aug 2022 23:02:49 +0000
Message-ID: <188403.c1229028134@nixpkgs.nixlore.dev>
In-Reply-To: <188403@nixpkgs.nixlore.dev>
References: <188403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188403#issuecomment-1229028134
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are working on the migration to NixOS and Solanum over at https://codeberg.org/hackint/nixos-config.
> 
> What I'm saying is: Sure, you can migrate charybdis here all you want, but don't rely on ziplinks, because they're going to go away once you migrate, which you should.

Ah, sorry, misunderstood. You're right, I forgot about that. Hm, do you think it's better to let downstream users do their overrides then? I can just edit it to add myself as a maintainer as I want to be pinged on this derivation anyway.

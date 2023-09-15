From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Fri, 15 Sep 2023 09:26:13 +0000
Message-ID: <254942.c1720963291@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1720963291
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nano is imho a good idea to have available in NixOS by default, it's small and easy to use. I'm guessing not having an editor can be hard to recover from on NixOS installations if you forget to include one in your configuration.
> 
> True, but I think it would be more appropriate to add it in the default configuration produced by `nixos-generate-config`, not here.

I also think that's a better way. Would be nice to just remove the functionality as it seems rather arbitrary.

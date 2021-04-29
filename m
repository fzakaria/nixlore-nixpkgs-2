From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Thu, 29 Apr 2021 20:16:10 +0000
Message-ID: <114419.c829566438@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-829566438
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > a module wouldn't even be necessary.
> 
> I think they're still worth having, if only for discoverability in https://search.nixos.org/options

Keep in mind, it might be nice to have, but every option we add slows down Nix rebuilds, as it has to parse all these expressions :) If we kan K.I.S.S then lets do that, and add them to the nixos wiki instead! :)

@Pacman99 I want to test this soon! I just need to clean up all my machines...

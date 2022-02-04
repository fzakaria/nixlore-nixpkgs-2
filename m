From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Fri, 04 Feb 2022 16:52:26 +0000
Message-ID: <158034.c1030165905@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030165905
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's the case then the file resulting from the concatenation will have to be stored somewhere in the nix store, but I was under the impression that a module typically does not have its own presence in the nix store.  It'd be part of the larger derivation.  Do you have an idea what that might look like or how that might work?

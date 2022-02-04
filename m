From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Fri, 04 Feb 2022 22:30:49 +0000
Message-ID: <158034.c1030402084@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030402084
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was under the impression that a module typically does not have its own presence in the nix store. It'd be part of the larger derivation.

That's actually what happens when you set something via `environment.etc`, so I guess that's fine.

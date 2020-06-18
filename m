From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.geojson: unmark as broken
Date: Thu, 18 Jun 2020 10:22:19 +0000
Message-ID: <90677.c645927690@nixpkgs.nixlore.dev>
In-Reply-To: <90677@nixpkgs.nixlore.dev>
References: <90677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90677#issuecomment-645927690
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I agree with @worldofpeace, it’s super easy to wrap `pkgs.haskell.lib.markUnbroken` around your package, so we can have our cake and eat it, too.

It should be better documented how to mark packages as unbroken at the same time however.

From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ardour: 7.5 -> 8.0
Date: Thu, 12 Oct 2023 15:12:23 +0000
Message-ID: <259979.c1759804586@nixpkgs.nixlore.dev>
In-Reply-To: <259979@nixpkgs.nixlore.dev>
References: <259979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259979#issuecomment-1759804586
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Thanks for the PR!
> > > Personallly, I'd feel better if we keep 7.5 around until 8 has proven it's stability.
> > 
> > 
> > I feel like it should not be up to the maintainers of nixpkgs to gate _application packages_ on versions (as opposed to libraries that might break lots of downstream stuff). If you want to have stable application packages, you can run stable nixos, or add an ardour7 package, or use an overlay, or simply not update.
> 
> I agree, but I interpreted "keep 7.5 around" as meaning replace the temporary `ardour_6` package with a temporary `ardour_7` package as the latest fail-safe. This was certainly a good idea last time—7.0 had [issues](https://ardour.org/news/7.1.html)—so I'd be happy to amend the PR if there are no objections.

Yes, that is what I meant.

From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:52:25 +0000
Message-ID: <164163.c1067378938@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1067378938
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The basic motivation is that some applications like thunar are wrapped twice, once by `wrapGAppsHook` and once manually to add support for plugins
> 
> This can be easily fixed with wrapperArgs and has nothing to do with makeBinaryWrapper and needs to be fixed independently.

That would work if the two wrappings happened in the same derivation, but there's a separate wrapper.nix stage.

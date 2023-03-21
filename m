From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Tue, 21 Mar 2023 07:27:43 +0000
Message-ID: <217587.c1477382369@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#issuecomment-1477382369
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this affects the output of the compiler, @mdarocha? That's unfortunate...
> 
> 
> 
> I'll try to look into this more.

See https://learn.microsoft.com/en-us/dotnet/core/extensions/globalization-icu

If you consider this fix critical enough that forcing the changes mentioned there is ok, go ahead. I would prefer to be careful about such a global change though.

Maybe you'll find an idea for another approach in the docs above? There's some mention of using a local icu library.

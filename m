From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-icon-theme: remove some dependencies
Date: Thu, 02 Dec 2021 17:49:10 +0000
Message-ID: <148285.c984857146@nixpkgs.nixlore.dev>
In-Reply-To: <148285@nixpkgs.nixlore.dev>
References: <148285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148285#issuecomment-984857146
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure about the Darwin error, but I don't think this should be build on Darwin anyway.
> 
> Maybe mark Darin as either broken or just set `meta.plaforms` for something else.

Set `meta.platforms` to `linux`.

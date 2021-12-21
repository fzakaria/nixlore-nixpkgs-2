From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Tue, 21 Dec 2021 18:23:01 +0000
Message-ID: <151234.c998997880@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-998997880
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault thanks for your efforts. Unfortunately I do disagree with most of those changes though. Could you provide a rationale for them (i.e. is there also a use-case in or outside Nixpkgs that requires this degree of customization)?

I'd just keep enabling all features for now and only introduce such options when there's a need for them (to keep unnecessary complexity to a minimum).

I'm also against setting options to their defaults (`"-Dexamples=true"` and `"-Dxcb-errors=enabled"`). And if we want to make the backends and renderers configurable they should default to `[ "auto" ]` (or e.g. `null`) - i.e. all enabled).

This is just my personal opinion though and it's up for debate ;)

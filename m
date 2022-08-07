From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.sway: add a package option
Date: Sun, 07 Aug 2022 18:52:38 +0000
Message-ID: <185157.c1207465184@nixpkgs.nixlore.dev>
In-Reply-To: <185157@nixpkgs.nixlore.dev>
References: <185157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185157#issuecomment-1207465184
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a package option is generally a good thing for most options. Perhaps we could set `internal = true` to leave it undocumented, seems be that way in some other modules, although I don't think there is any particular rule for it.

In any case, I don't actually use sway personally, but perhaps some addition options could be added to modify the wrapper further, like extra options to pass to the override or a flag to disable it outright?

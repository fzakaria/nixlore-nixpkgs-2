From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: 1.3.2 -> 1.3.3
Date: Sat, 01 May 2021 19:14:10 +0000
Message-ID: <121423.c830680610@nixpkgs.nixlore.dev>
In-Reply-To: <121423@nixpkgs.nixlore.dev>
References: <121423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121423#issuecomment-830680610
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> April 30th | Breaking changes to any package which needs to target staging is disallowed

Not sure if we want this change in 21.05 or wait until May 14th. Feedback welcome.
It's mostly fixes and no (obvious) breaking changes so we probably want it. Fixes:
- https://gitlab.freedesktop.org/glvnd/libglvnd/-/commit/a527411da713b2068974c46d7129326520dc5923
- https://gitlab.freedesktop.org/glvnd/libglvnd/-/commit/dd2d28a033857cc303415a96141fb6d71121e530

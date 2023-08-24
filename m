From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 13:01:32 +0000
Message-ID: <251115.c1691632771@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691632771
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation of of `waybar-experimental` solves the problem entirely. It makes `wlr/workspaces` work and according to Vaxry (the Hyprland developer) Hyprland has been respecting the protocol needed by wlr/workspaces for the past 3 months, without further patching.

edit: just tested and it IN FACT works without further patching.

If @AndersonTorres is against providing two separate packages, then I propose enabling experimental patches *by default* as they do nothing other than providing extra functionality (and solve our problems.)

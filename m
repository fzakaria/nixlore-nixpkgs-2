From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sun, 05 Dec 2021 17:48:24 +0000
Message-ID: <148550.c986272008@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986272008
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 for building with wayland enabled by default. 

Strongly against this unless it becames default upstream, it is disabled for a reason.
I haven't used it for a much, but already found some bugs that render it unusable, like it doesn't bind tablet button handlers, and so you can't rotate viewport using pen button, you have to use mmb emulation with alt.

I really haven't tested it enought to know better than upstream does.

Separate package could be a thing, so users don't  have to build it themselves, perhaps, i need to think about it.

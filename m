From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 16:53:49 +0000
Message-ID: <138180.c974239149@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974239149
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things that don't work with this patch: Discord stops functioning at all, rendering a black window.

This can be worked around by running it as `discord --disable-gpu`. I'm unsure if we'd want to do anything about it; it's also supposed to run natively on Wayland now, which would be superior, but I figure out how to test it.

On the flip side, previously youtube.com crashed the tab in Firefox. Now it works fine.

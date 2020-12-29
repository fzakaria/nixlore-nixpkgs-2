From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Add `/run/opengl-driver` to bubblewrap bind mounts
Date: Tue, 29 Dec 2020 23:14:58 +0000
Message-ID: <107486.c752272546@nixpkgs.nixlore.dev>
In-Reply-To: <107486@nixpkgs.nixlore.dev>
References: <107486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107486#issuecomment-752272546
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about without setting that? We'd want it to work as intended

It works both ways, I just wanted to show that under normal circumstances when `WEBKIT_DISABLE_COMPOSITING_MODE` is set to `0` (the default) it works fine, meaning the workaround of _enabling_ `WEBKIT_DISABLE_COMPOSITING_MODE` is not needed, at least on my hardware.

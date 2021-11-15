From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Remove X11 dependency
Date: Mon, 15 Nov 2021 12:24:44 +0000
Message-ID: <143423.c968860401@nixpkgs.nixlore.dev>
In-Reply-To: <143423@nixpkgs.nixlore.dev>
References: <143423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143423#issuecomment-968860401
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes clipboard integration on plasma x11 to fail (perhaps as expected).

> We should keep this mechanism untouched and let the user decide which mechanism is used.

Perhaps adding the clipboard provider to the path should be documented somewhere as users (well at least I) would think the issue is with their configuration or a bug.

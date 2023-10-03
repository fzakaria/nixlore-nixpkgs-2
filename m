From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nload: enable on darwin
Date: Tue, 03 Oct 2023 21:33:23 +0000
Message-ID: <258864.c1745760366@nixpkgs.nixlore.dev>
In-Reply-To: <258864@nixpkgs.nixlore.dev>
References: <258864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258864#issuecomment-1745760366
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch should be applied on all platforms, if it does not break anything on linux. Ideally of course upstreamed.

what about the `autoreconfHook`? it is only needed to update the `configure` script to know that macOS works

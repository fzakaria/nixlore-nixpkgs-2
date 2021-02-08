From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: cleanup
Date: Mon, 08 Feb 2021 15:44:38 +0000
Message-ID: <112299.c775240449@nixpkgs.nixlore.dev>
In-Reply-To: <112299@nixpkgs.nixlore.dev>
References: <112299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112299#issuecomment-775240449
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well is the plan to still delete `dwm-git` and go with just the overlay?
Or is @ivankovnatsky happy to take over from xeji maintaining it in nixpkgs?

Also if we're going to keep it in nixpkgs, it should really be an overlay of the original dwm. Especially now that they're identical excluding the modified name, different src, extra lines on the description, and the different maintainers

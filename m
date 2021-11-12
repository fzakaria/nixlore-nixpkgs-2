From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Fri, 12 Nov 2021 21:09:48 +0000
Message-ID: <145382.c967562246@nixpkgs.nixlore.dev>
In-Reply-To: <145382@nixpkgs.nixlore.dev>
References: <145382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145382#issuecomment-967562246
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, *technically* there is no collision. However I would find it weird to know one as `disable-unredirect` and the other as `disable-unredirect-fullscreen-windows`. I'd suggest to stick with our current custom name and call it `disable-unredirect-2`. What do you think? Alternatively, we can also add a mechanism so that our extension is known under both names.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: markdown transition fixes
Date: Sat, 31 Dec 2022 16:04:29 +0000
Message-ID: <208407.c1368246192@nixpkgs.nixlore.dev>
In-Reply-To: <208407@nixpkgs.nixlore.dev>
References: <208407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368246192
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try to keep it simple for two reasons
 - the markdown transition is a temporary state of affairs
 - `_module` is added to _every_ module, including _all_ submodules, so doing anything extra there will have a sizable performance impact

Also simple is good.
I'd be ok with hiding `_module.args` docs unconditionally for now, and enable it later. (Sorry @infinisil)

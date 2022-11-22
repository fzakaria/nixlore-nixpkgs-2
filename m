From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 22 Nov 2022 13:16:36 +0000
Message-ID: <201268.c1323664450@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1323664450
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to switch to native bootstrapping instead. On Hydra side we don't even have native x86_64-darwin anymore but just rosetta emulation.

@vcunat I took as stab at this in #202347, but think it requires a little bit more work.

Even if it worked first try, I think having both fixes doesn't hurt. 🙂

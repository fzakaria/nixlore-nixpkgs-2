From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: prevent Makefile from seeing /etc/debian_version
Date: Wed, 13 Apr 2022 23:05:48 +0000
Message-ID: <164069.c1098560235@nixpkgs.nixlore.dev>
In-Reply-To: <164069@nixpkgs.nixlore.dev>
References: <164069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164069#issuecomment-1098560235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The better solution would be to turn on the nix sandbox. wink

Yeah, I agree.  After further consideration, this PR probably isn't worth the noise it adds to `recoll/default.nix`.

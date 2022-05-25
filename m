From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Wed, 25 May 2022 16:20:39 +0000
Message-ID: <173782.c1137495689@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1137495689
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand why blueprint-compiler doesn't work from `nix shell .#blueprint-compiler`.

`nix shell` doesn't populate `$GI_TYPELIB_PATH`.

But `$GI_TYPELIB_PATH` is populated when building a gtk program, so the problem doesn't show up there

From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: use working patch links
Date: Tue, 27 Jul 2021 14:03:18 +0000
Message-ID: <127620.c887540334@nixpkgs.nixlore.dev>
In-Reply-To: <127620@nixpkgs.nixlore.dev>
References: <127620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127620#issuecomment-887540334
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, even with the patch applied, these URLs don't work anymore :)

It was fixed in master in https://github.com/NixOS/nixpkgs/commit/67444f8a393846b1431cfeb936e83a9f24725e2d#diff-0b282ac9bfbff1b81087f6a14cc5a95f7a6abd32b1e87eeea7e168af2f12a418

I'll attempt a backport to 21.05 (that being said: I don't know the release process well, so feel free to comment :) )

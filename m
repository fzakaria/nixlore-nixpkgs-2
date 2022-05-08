From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Sun, 08 May 2022 18:46:56 +0000
Message-ID: <172016.c1120468352@nixpkgs.nixlore.dev>
In-Reply-To: <172016@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#issuecomment-1120468352
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Looks at `man-pages` that are, among other things, doc for `glibc`)

Maybe it would be cleaner to define separate `nginx-doc` and pass it to `nginx` as parameter then? Something with an explicit goal to evaluate twice, separately, to the same result, in some system setups looks a bit weird…

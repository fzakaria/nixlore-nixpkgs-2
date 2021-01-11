From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 08:56:37 +0000
Message-ID: <108947.c757750046@nixpkgs.nixlore.dev>
In-Reply-To: <108947@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#issuecomment-757750046
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say babelfish will work fine for 100% of the use case we have in Nixpkgs. At some point I manually went though everything to make sure it does.

What it doesn't support yet are quite niche and definitely not used in nixpkgs shell inits (things like arithmetic expressions). I will gladly take on the maintenance burden if we do find something that it doesn't work with. I know for me the speed up has been very noticeable.

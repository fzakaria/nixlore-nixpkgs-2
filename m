From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox high memory usage
Date: Wed, 15 Dec 2021 12:00:42 +0000
Message-ID: <150674.c994723260@nixpkgs.nixlore.dev>
In-Reply-To: <150674@nixpkgs.nixlore.dev>
References: <150674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150674#issuecomment-994723260
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe Firefox does not immediately free the memory if you are not under memory pressure so I think this is only a problem if it also causes issues with high system memory usage.

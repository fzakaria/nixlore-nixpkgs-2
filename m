From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCC packaging -- separating compilers from runtime libraries
Date: Fri, 04 Nov 2022 20:45:32 +0000
Message-ID: <132340.c1304224225@nixpkgs.nixlore.dev>
In-Reply-To: <132340@nixpkgs.nixlore.dev>
References: <132340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132340#issuecomment-1304224225
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes a lot of sense. I was experimenting a bit more this morning and building the libraries individually is literally 30 seconds on my machine. Building `gcc.cc` as it exists today is 30 mins!

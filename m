From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Sun, 09 Apr 2023 20:07:09 +0000
Message-ID: <222273.c1501203807@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1501203807
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 Hmm, this looks to be a C++11 vs 17 issue:
* https://stackoverflow.com/questions/52777209/compiler-cant-find-aligned-alloc-function
* https://github.com/marian-nmt/marian-dev/issues/227

Perhaps this is the sort of thing we should raise with upstream?

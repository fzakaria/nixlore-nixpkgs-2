From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/package-list: use eval for password command
Date: Fri, 30 Jul 2021 23:08:04 +0000
Message-ID: <131971.c890245484@nixpkgs.nixlore.dev>
In-Reply-To: <131971@nixpkgs.nixlore.dev>
References: <131971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131971#issuecomment-890245484
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, we should behave like cabal. What does it do with newlines in the output? If it just reads the first line we could hardcode the `| head -n1` in our script…

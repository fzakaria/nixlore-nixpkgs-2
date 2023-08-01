From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 20:09:20 +0000
Message-ID: <245509.c1661009046@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1661009046
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a minor change to fix the infinite recursion (which I think is related to `wheel`). It does not include the `--skip-dependency-checks` part that causes problems. (I still need to look into ofborg eval failures, related to Python 2 code path.) Please feel free to play around with it if you guys want, and thank you for doing so.

From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Wed, 27 Sep 2023 15:33:27 +0000
Message-ID: <225904.c1737637160@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1737637160
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to enable xsimd if we can. If 11 really is incompatible, I think it's worth bringing 10 back in a separate derivation. The two are used together quite often, after all.

By downgrading xsimd, I've got it working with xtensor on x86_64-linux. aarch64-linux is unfortunately blocked by https://github.com/xtensor-stack/xsimd/issues/945.

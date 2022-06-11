From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Sat, 11 Jun 2022 19:50:57 +0000
Message-ID: <171859.c1152988551@nixpkgs.nixlore.dev>
In-Reply-To: <171859@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#issuecomment-1152988551
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to add `NIX_CFLAGS_COMPILE = "-Wno-error";`

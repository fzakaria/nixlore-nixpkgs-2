From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.6.0 -> 4.7.0
Date: Thu, 25 Feb 2021 10:39:57 +0000
Message-ID: <114172.c785797028@nixpkgs.nixlore.dev>
In-Reply-To: <114172@nixpkgs.nixlore.dev>
References: <114172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114172#issuecomment-785797028
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, looks good. I'll post a follow up patch since wolfssl now has the --enable-reproducible build flag, which fixes the recursive cycle more elegantly (and is also used by distro builds).

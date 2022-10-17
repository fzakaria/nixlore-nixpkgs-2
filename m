From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p910nd: fix darwin build
Date: Mon, 17 Oct 2022 13:37:45 +0000
Message-ID: <196420.c1280875497@nixpkgs.nixlore.dev>
In-Reply-To: <196420@nixpkgs.nixlore.dev>
References: <196420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196420#issuecomment-1280875497
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we just unconditionally change `gcc` to `cc` which should work with any compiler (at least both gcc and clang)?

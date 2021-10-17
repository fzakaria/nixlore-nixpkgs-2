From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bison: 3.7.6 -> 3.8.2
Date: Sun, 17 Oct 2021 13:51:04 +0000
Message-ID: <141210.c945128162@nixpkgs.nixlore.dev>
In-Reply-To: <141210@nixpkgs.nixlore.dev>
References: <141210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141210#issuecomment-945128162
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that tests fail on `pkgsMusl.bison` due to gnulib's conservative workaround for `musl` (does not get enabled in nixpkgs). Applied workaround unconditionally. Now all tests pass on `x86_64-musl`.

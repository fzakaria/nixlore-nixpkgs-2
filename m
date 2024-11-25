From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] cairo: 1.16.0 -> 1.18.0
Date: Mon, 25 Nov 2024 15:49:33 +0000
Message-ID: <257301.c2498387090@nixpkgs.nixlore.dev>
In-Reply-To: <257301@nixpkgs.nixlore.dev>
References: <257301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257301#issuecomment-2498387090
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `cairo` bump changed `x11Support` condition from `!stdenv.isDarwin` to `!stdenv.isDarwin || true` which seems to be an effective `true`. Should it be just `true`? Or it's a debug leftover that should be `!stdenv.isDarwin`?

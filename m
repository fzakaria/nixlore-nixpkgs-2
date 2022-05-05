From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Thu, 05 May 2022 21:24:50 +0000
Message-ID: <171698.c1119060232@nixpkgs.nixlore.dev>
In-Reply-To: <171698@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698#issuecomment-1119060232
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.fetchurl is indeed not allowed. But there should be alternatives (doesn't just doing fetchurl not work for a file).

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Thu, 05 Nov 2020 08:54:52 +0000
Message-ID: <102662.c722238061@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-722238061
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth The golang bootstrapping issue is fixed in https://github.com/NixOS/nixpkgs/pull/101843 - instead of reverting the tzdata bump, we should simply backport that fix, too.

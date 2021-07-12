From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: allow specifying BIND package
Date: Mon, 12 Jul 2021 12:10:07 +0000
Message-ID: <129934.c878226494@nixpkgs.nixlore.dev>
In-Reply-To: <129934@nixpkgs.nixlore.dev>
References: <129934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129934#issuecomment-878226494
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Overlays are a fine choice to replace the bind package.

This offers another choice that may be more terse or less complicated. There many other examples of using a `package` option already in NixOS and I figured this approach was relatively standard already.

One example I can think of where this might be better than overlays is if one wanted to use a different version of the bind server but leave the the dnsutils package unchanged.

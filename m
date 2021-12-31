From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: `buildFlags` is still required in some cases that are not `ldflags` or `tags`
Date: Fri, 31 Dec 2021 20:59:35 +0000
Message-ID: <152812.c1003450360@nixpkgs.nixlore.dev>
In-Reply-To: <152812@nixpkgs.nixlore.dev>
References: <152812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152812#issuecomment-1003450360
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoModule` requires that vendoring is provided by `buildGoModule`, I don't see that `readonly` will do that.

 Can you provide more context for what you're trying to do please? Providing the derivation you want to build would be preferable.

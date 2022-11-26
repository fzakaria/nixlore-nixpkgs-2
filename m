From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sat, 26 Nov 2022 23:51:34 +0000
Message-ID: <203000.c1328134496@nixpkgs.nixlore.dev>
In-Reply-To: <203000@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#issuecomment-1328134496
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually managing licences is a maintenance burden when it can be resolved by a simple upstream fix. Removing packages without a working `spdx_id` for now, they can be added back when they have been fixed upstream.

`gitlab` is reading the license from the "old" github repo, it's correct at the moment and hopefully it won't change. Adding proper support for providers hosted on gitlab isn't worth the hassle for one provider.

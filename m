From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: fix infinite recursion with ffmpeg
Date: Wed, 15 Feb 2023 17:09:55 +0000
Message-ID: <216385.c1431703361@nixpkgs.nixlore.dev>
In-Reply-To: <216385@nixpkgs.nixlore.dev>
References: <216385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216385#issuecomment-1431703361
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure. How can I test that without evaluating a whole NixOS system?

its just a normal overlay so it can be tested like normal

> Shouldn't the proper fix be to use final/self rather than prev/super then?

that would be a double infinite recursion :P

From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.1.0 -> 1.1.1
Date: Sun, 21 Jun 2020 13:27:00 +0000
Message-ID: <91126.c647128347@nixpkgs.nixlore.dev>
In-Reply-To: <91126@nixpkgs.nixlore.dev>
References: <91126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91126#issuecomment-647128347
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging.

> An additional glitch is that `stdenv.lib` is introduced to the lexical scope of `[]`.

Interesting. I guess I'll change it going forward :sweat_smile: 
I'm pretty new to nix so I'd love to know the potential consequences of doing this. :slightly_smiling_face: 
I'm guessing adding `with` here `buildInputs = with stdenv; lib.optionals isDarwin [ Security CoreServices ];` run into the same issue?

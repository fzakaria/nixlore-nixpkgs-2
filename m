From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.8.0 -> 4.9.0
Date: Mon, 14 Nov 2022 11:01:50 +0000
Message-ID: <194302.c1313489789@nixpkgs.nixlore.dev>
In-Reply-To: <194302@nixpkgs.nixlore.dev>
References: <194302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194302#issuecomment-1313489789
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh of course - you could roll back lego too. Assuming you are using flakes:

- Add the nixpkgs repo at a revision before this PR (nixpkgs_old).
- Add an overlay setting lego to the old package

I'm on mobile but I'd otherwise type out an example overlay 😅

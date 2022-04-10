From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: 1.10.6 -> 1.10.8
Date: Sun, 10 Apr 2022 03:49:45 +0000
Message-ID: <168087.c1094169498@nixpkgs.nixlore.dev>
In-Reply-To: <168087@nixpkgs.nixlore.dev>
References: <168087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168087#issuecomment-1094169498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am quite confused why are we doing all that variable renaming in the patch, instead of just changing the existing variables. The only benefit I see is that it would let us know when upstream added a new file to installed tests, since Meson would fail on referencing a non-existent variable – but we could achieve the same by just diffing the outputs.

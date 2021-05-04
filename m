From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 06:15:28 +0000
Message-ID: <121555.c831706850@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-831706850
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed it, but only because It didn't properly build a release for a mix project, and I thought it was not being used.
Also, I wasn't sure all the stuff around the bootstrap script was being used. When I asked other people that i thought were active, nobody else used it.

I would say here, we can bring it back, we just have to test that each piece is actually being used and perhaps document it.
I would bring it and only use things that are needed by the mix2nix project. We can add on top as we find things are needed. If we ever encounter a problem, we can always dig into the git commits too find old potential solutions.

Let me know if you want more information on anything.

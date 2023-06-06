From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310
Date: Tue, 06 Jun 2023 10:34:05 +0000
Message-ID: <236170.c1578403234@nixpkgs.nixlore.dev>
In-Reply-To: <236170@nixpkgs.nixlore.dev>
References: <236170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236170#issuecomment-1578403234
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy thanks for coming by so quickly.
It was just a corrupted store actually.
running a nix store verify and repair on the faulty path fixed it.
Sorry for the trouble!

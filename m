From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Sun, 21 Feb 2021 03:54:06 +0000
Message-ID: <113849.c782791698@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-782791698
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo If you have time, you could try adding a preCheck including something to check that the src is actually what it is supposed to be. And anothing thing to check the source of the failing test that is reported. Maybe there is another patch to be applied for darwin?
The preCheck could be just something to `cat` a file and check the line number reported.
Here are some [potential informations](https://nixos.org/manual/nixpkgs/stable/#ssec-check-phase) in case

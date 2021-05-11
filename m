From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 00:07:28 +0000
Message-ID: <122374.c837528590@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-837528590
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last thing that I think we should do, is test this on a typical project.
Unfortunately this should be tested with something like mix2nix.
The problem I had when trying to run the project was that, mix thought the dependencies were not compiled.
The other approach we could do would be to just merge this and fix it later.

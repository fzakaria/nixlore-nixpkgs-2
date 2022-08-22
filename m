From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: 13.0.1 -> 13.1.0
Date: Mon, 22 Aug 2022 06:26:58 +0000
Message-ID: <187334.c1221901478@nixpkgs.nixlore.dev>
In-Reply-To: <187334@nixpkgs.nixlore.dev>
References: <187334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187334#issuecomment-1221901478
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because the `wolfram-engine` is a proprietary program that can't be redistributed. To use it, you first have to  download it and put it in the store, as explained in the error message that you get if you try to build it without the program being in the store. Once it's in the store, it's patched and installed correctly.

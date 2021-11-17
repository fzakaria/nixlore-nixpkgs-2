From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: apple-silicon
Date: Wed, 17 Nov 2021 15:38:36 +0000
Message-ID: <142946.c971700007@nixpkgs.nixlore.dev>
In-Reply-To: <142946@nixpkgs.nixlore.dev>
References: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946#issuecomment-971700007
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed the following:

 - it works on x86_64 linux
 - It works on x86_64 darwin
 - When compiling on aarch64-darwin:
     - `-O0` works
     - `-O1` works
     - `-O2` does not work
     - `-O3` does not work

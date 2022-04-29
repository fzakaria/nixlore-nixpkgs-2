From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: extraApps url file caching error
Date: Fri, 29 Apr 2022 00:16:16 +0000
Message-ID: <170719.c1112768387@nixpkgs.nixlore.dev>
In-Reply-To: <170719@nixpkgs.nixlore.dev>
References: <170719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170719#issuecomment-1112768387
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I was not clear, I changed the version and url, but not the hash, and `nixos-rebuild switch` worked. I changed the hash to something invalid, `sha256-AAA...AAA=`, that broke, and the old hash no longer worked, only the new one.

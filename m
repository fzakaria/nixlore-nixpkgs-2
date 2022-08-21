From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: init at 0.9
Date: Sun, 21 Aug 2022 21:40:32 +0000
Message-ID: <187771.c1221625819@nixpkgs.nixlore.dev>
In-Reply-To: <187771@nixpkgs.nixlore.dev>
References: <187771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187771#issuecomment-1221625819
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I thought you'd have to do something in the codebase before you could replace it, but nice to see it works.

> integration testings: use an Archlinux image and execute their tests, in our world, it would use NixOS Tests mechanism but may need my another PR on EFI disk images.

I've never actually written the integration tests to be runnable in a CI. They have usually been ran with a local kernel build and some magic. I'd ignore them and just run the unit-tests.

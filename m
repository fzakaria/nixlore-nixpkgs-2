From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 14:57:30 +0000
Message-ID: <194942.c1474871911@nixpkgs.nixlore.dev>
In-Reply-To: <194942@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#issuecomment-1474871911
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it was working for me before merging. But I can confirm that what is in master is no longer functional.

~~I just removed the `pre/postInstallHook` which fixes it for me again.~~ I'll also test this on my x86 NixOS machine for mguentner and submit a PR fixing both issues if I can, then link it here.

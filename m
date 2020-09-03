From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: 1.4.3 -> 1.4.4
Date: Thu, 03 Sep 2020 20:23:01 +0000
Message-ID: <96953.c686735604@nixpkgs.nixlore.dev>
In-Reply-To: <96953@nixpkgs.nixlore.dev>
References: <96953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96953#issuecomment-686735604
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have finally found the problem. I was doing the hash for `out/bloop` instead of the hole `out` directory.

Using `nix-hash --type sha256 --base32 out/` calculated the proper hash. I do not have an OSX machine to test though.

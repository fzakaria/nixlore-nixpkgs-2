From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-aarch64-embedded: init at 11.3.rel1
Date: Mon, 09 Oct 2023 18:47:08 +0000
Message-ID: <201278.c1753484983@nixpkgs.nixlore.dev>
In-Reply-To: <201278@nixpkgs.nixlore.dev>
References: <201278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201278#issuecomment-1753484983
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm interesting... Have you tried using `pkgsCross.aarch64-embedded.stdenv.cc`?

I did not even think to try this :man_facepalming: 

The `gcc-arm-embedded` toolchain isn't compiled from source in nixpkgs, I had assumed it would be the same for `aarch64`.

Thanks for the pointer in the right direction!

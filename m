From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-categories: Unbreak the build (trivial hash change)
Date: Mon, 02 Nov 2020 14:57:51 +0000
Message-ID: <102334.c720522814@nixpkgs.nixlore.dev>
In-Reply-To: <102334@nixpkgs.nixlore.dev>
References: <102334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102334#issuecomment-720522814
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the quick review, @alexarice! I obtained the correct hash using:

    nix-prefetch-git https://github.com/agda/agda-categories v0.1.4

This command should not use any cache.

To others following along: The failures reported by @SuperSandro2000 are spurious, probably because compilation failed because there was not enough memory. As @alexarice confirmed that it works, I believe this is good for merge!

From: "pl-semiotics" <pl-semiotics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 04 Nov 2020 07:43:19 +0000
Message-ID: <102503.c721567043@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-721567043
X-GitHub-Login: pl-semiotics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben, unfortunately, I have not used their toolchain, so I can't say for sure---I wasn't aware of it (or, possibly, it didn't exist---I'm not sure) when I first set up the nix-remarkable overlay. I could try to take a look at it ~this weekend to audit it and see if it works for my current use cases (unfortunately, I don't believe I still have copies of the experiments that necessitated the switch to the binary toolchain in the first place). It does look promising, though!

If the open source toolchain here works well enough (hopefully!), we should remove the rmToolchain packages in their entirety, since they're just the equivalent of cc-wrapper for the binary toolchain.

From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_10: cross-compilation support
Date: Wed, 28 Apr 2021 07:47:14 +0000
Message-ID: <100574.c828230827@nixpkgs.nixlore.dev>
In-Reply-To: <100574@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574#issuecomment-828230827
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash well I just edited that one' descriptions to point out I didn't really end up fixing all the cross things :)

Testing the one use case I'm focused on right now (cross compiling unwrapped llvmPackages_11), it looks like it works as long as I remove `lld` from `clang-unwrapped'`s `buildInputs`.

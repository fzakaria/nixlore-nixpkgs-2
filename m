From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 15:06:35 +0000
Message-ID: <129503.c878356487@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878356487
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this has been discussed somewhere and I've just not seen it, but in case it hasn't:
Why aren't we just doing our own profiling run and generating the data ourselves during the build? That way we'd be able to use whichever LLVM and rustc version we'd want. I seem to remember other distributions doing it that way.
I understand that it would probably significantly increase the build time, but personally, I'd rather have a longer build than having to maintain a separate rust version and have to stick with the LLVM version mozilla happens to use.

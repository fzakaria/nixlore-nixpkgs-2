From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isCross convenience attr
Date: Thu, 27 Jan 2022 00:36:03 +0000
Message-ID: <156908.c1022733115@nixpkgs.nixlore.dev>
In-Reply-To: <156908@nixpkgs.nixlore.dev>
References: <156908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156908#issuecomment-1022733115
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do
> 
> ```
> stdenv.buildPlatform != stdenv.hostPlatform
> ```
> 
> all over Nipxkgs, not what you wrote. host != target is much more niche and only for compilers.

Heh, working on two things at once and mixed things up

> I've resisted adding this, because I think it's important that people know what the platforms mean, and `isCross` allows people to not know.

While I agree with your hopes here, I fail to see how the addition of `isCross` is significant to people knowing the meaning of the platforms. It's really common to see people ask "how do I check if I'm cross compiling" and being told `buildPlatform != hostPlatform` and they move on with their days.

Just because I see the words `buildPlatform` and `hostPlatform` doesn't mean I'll go understand their meaning, IMO.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 03 Mar 2022 15:06:15 +0000
Message-ID: <147077.c1058134616@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1058134616
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RFC

_IETF_ [RFC 7396](https://datatracker.ietf.org/doc/html/rfc7396). Interesting.

> so I’d expect it to be proven useful in practice.

I'm a teapot ;)
But yeah, there's a non-zero chance a Nix user may encounter it somewhere.

Both algorithms are useful.

In my experience working with functions like these, you want to use the least powerful function that satisfies your requirements, as it is generally the simplest and fastest. The latter is relevant for `lib` code like the module system.

So I'm also in favor of having both.

> https://code.tvl.fyi/tree/users/Profpatsch/lens.nix?id=4b5271e69851dcbf42794c3a1056a57b80a89041#n106

Profpatsch patching profunctors? :D quite a mouthful

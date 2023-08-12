From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 14:09:26 +0000
Message-ID: <246939.r1575159861@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#pullrequestreview-1575159861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to deny the usefulness and concision of this type. I'm biased towards writing fairly generic code that tries to be forward compatible, but a lot of modules just don't are that way.
That said, the type should come with a caveat that the original definition is lost and can not be recovered in a later change without changing the module interface in a possibly breaking manner.

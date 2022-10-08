From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Sat, 08 Oct 2022 00:18:42 +0000
Message-ID: <194310.c1272174109@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1272174109
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or, if you want to be really nice, though I don't know offhand if there is precedent for this;
> You can add a deprecation warning and remove -bin later.

Aliases are supposed to eventually get turned into errors, so I could just make it throw now instead of letting that happen later. That way people know there is a from-source package to use instead of it just disappearing or being silently aliased

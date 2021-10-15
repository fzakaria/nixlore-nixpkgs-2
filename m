From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging regression] python3Packages.afdko: build failure:
Date: Fri, 15 Oct 2021 09:06:57 +0000
Message-ID: <141423.c944129662@nixpkgs.nixlore.dev>
In-Reply-To: <141423@nixpkgs.nixlore.dev>
References: <141423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141423#issuecomment-944129662
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream change looks very minor: [unified-font-object/ufoNormalizer@0.6.0...0.6.1](https://github.com/unified-font-object/ufoNormalizer/compare/0.6.0...0.6.1)

Yeah, disabling the offending test is most likely fine, but I'd like to do it separately (later), since the afdko PR is already big enough.

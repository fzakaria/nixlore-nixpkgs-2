From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Thu, 25 Aug 2022 12:15:53 +0000
Message-ID: <170215.c1227178506@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1227178506
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the compilation for a bit, but stumbled upon a `prelink` compilation error. It was fixed in da1ea54ad82fee3b3f5a825cb4f7151457c87f01, so if you could rebase your PR, it would help me test this further. But since it went pretty far, I think we can be pretty confident that it works.

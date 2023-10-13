From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Fri, 13 Oct 2023 09:49:18 +0000
Message-ID: <257792.c1761235308@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1761235308
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching it this way was no good. Now there is a cyclic dependency from: curl -> apple_sdk -> cpio -> fetchurl -> curl.

I don't understand how it is possible to build curl right now.

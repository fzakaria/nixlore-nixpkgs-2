From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 21 May 2021 17:33:51 +0000
Message-ID: <123279.c846124156@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-846124156
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, good to know. I was trying to opposite direction next, cherry-pick libxml2 2.9.12 into `master`. That's these two commits:

 - d01a4e3fe99cdc9f4015e741edfd3c77a5d90a37
 - 76c58493d78d5f06ed62e0b8309f223232dfc309

Unfortunately, I'm again blocked by gnutls. 😕 I think it's actually an issue with my local qemu VM, that mysteriously hangs at various idle points, because the failures are random timeouts in tests.

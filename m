From: "Olical" <Olical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress 0.47.04 -> 0.47.05
Date: Thu, 04 Mar 2021 18:12:21 +0000
Message-ID: <112698.c790820745@nixpkgs.nixlore.dev>
In-Reply-To: <112698@nixpkgs.nixlore.dev>
References: <112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112698#issuecomment-790820745
X-GitHub-Login: Olical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segfault goes away if I run as sudo :thinking: so it's trying to perform an [mmap](https://linux.die.net/man/2/mmap) that it doesn't have access to when I have sound enabled... how odd. Not sure how to proceed, but I guess since the update it's trying to access a sound thing it doesn't have access to. Maybe this is specific to my local user on NixOS? It works fine in the previous version :thinking:

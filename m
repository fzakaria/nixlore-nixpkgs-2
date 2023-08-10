From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.keymash: init at 0.1.1
Date: Thu, 10 Aug 2023 14:36:54 +0000
Message-ID: <248249.r1572014198@nixpkgs.nixlore.dev>
In-Reply-To: <248249@nixpkgs.nixlore.dev>
References: <248249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248249#pullrequestreview-1572014198
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opposed to adding this kernel module to nixpkgs since it provides no clear value to users. `/dev/urandom` is much safer as a source of randomness which you could map or filter to home row keys by yourself if needed. This doesn't need to be a kernel module and is better done in userspace. What are the use cases? What value does this provide? Why does it need to be a device node? I don't even understand what meme this obviously satirical project references, if any.

I'm all for funny projects and trying out new stuff like writing kernel modules but this code has no place in a software distribution. For instance, I wrote https://github.com/fpletz/kernelroll as a joke a while back but would never ever advocate to add it to nixpkgs or any other software distribution.

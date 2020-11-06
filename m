From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-rebuild switch due to cpio segfault
Date: Fri, 06 Nov 2020 22:06:33 +0000
Message-ID: <102624.c723321236@nixpkgs.nixlore.dev>
In-Reply-To: <102624@nixpkgs.nixlore.dev>
References: <102624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102624#issuecomment-723321236
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the link to the issue. Unfortunately, my CPU supports both FMA and FMA4. But I am using the hardened profile, so it is true that I am using the scudo allocator. It does sound quite related.

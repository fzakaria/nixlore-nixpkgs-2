From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sat, 31 Oct 2026 03:18:50 +0000
Message-ID: <104091.c6538318357@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-6538318357
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed, as we have most of this in now:
- PIE by default in GCC (--enable-default-pie): https://github.com/NixOS/nixpkgs/pull/439314
- then pie hardening flag removed: https://github.com/NixOS/nixpkgs/pull/442510
- Stack clash protection: https://github.com/NixOS/nixpkgs/pull/318256
- libcxxhardeningfast / libcxxhardeningextensive: https://github.com/NixOS/nixpkgs/pull/442945
- glibcxxassertions: https://github.com/NixOS/nixpkgs/pull/414987
- shadowstack: https://github.com/NixOS/nixpkgs/pull/326819
- pacret: https://github.com/NixOS/nixpkgs/pull/324429

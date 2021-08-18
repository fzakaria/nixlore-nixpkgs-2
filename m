From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-08-18
Date: Wed, 18 Aug 2021 21:21:51 +0000
Message-ID: <134692.c901438839@nixpkgs.nixlore.dev>
In-Reply-To: <134692@nixpkgs.nixlore.dev>
References: <134692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134692#issuecomment-901438839
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the problem is that nearly every Linux kernel update includes security fixes and most of those do not have a CVE assigned, so hardened is almost always vulnerable. This is why I have been pushing for hardened 5.13 not to be merged without being separate from normal Linux, so we have at least one kernel that is not constantly vulnerable.

https://security.googleblog.com/2021/08/linux-kernel-security-done-right.html

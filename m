From: "alarixnia" <alarixnia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 16:05:46 +0000
Message-ID: <125234.c854839764@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854839764
X-GitHub-Login: alarixnia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd be renaming the most popular NetBSD architectures - the ones that weren't historically a.out (amd64, aarch64, sparc64...). Every single thing that uses a GNU build system would break. This is a terrible idea. Please don't rename our operating system.

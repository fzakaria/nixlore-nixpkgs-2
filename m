From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix darwin build
Date: Fri, 21 May 2021 09:14:46 +0000
Message-ID: <123872.c845809916@nixpkgs.nixlore.dev>
In-Reply-To: <123872@nixpkgs.nixlore.dev>
References: <123872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123872#issuecomment-845809916
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `out-of-tree` had a dependency on qemu, and fixing qemu unblocked that build. But yes, that failure is separate.

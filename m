From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Mon, 19 Dec 2022 21:17:35 +0000
Message-ID: <204125.c1358379109@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1358379109
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Want to note here:
You have to disable OpenCL and 32bit drivers don't currently compile (fails with linker errors)
looking into the 32bit driver one, though the OpenCL one is just caused by some bad patches on llvmPackages_git.compiler-rt-libc

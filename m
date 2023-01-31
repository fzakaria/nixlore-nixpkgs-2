From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Tue, 31 Jan 2023 22:48:07 +0000
Message-ID: <213862.c1411176621@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1411176621
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODOs for M110:
- [x] Test if it builds (~~I'm currently running a build~~)
- [x] Test if the VM test passes
- [x] Try to build with LLVM 15 which is finally in Nixpkgs (it might even already be required for M110 to build): https://github.com/NixOS/nixpkgs/pull/194634
- [ ] Cleanups (e.g., dropping `wayland` from the build inputs; more cleanups are overdue in general)

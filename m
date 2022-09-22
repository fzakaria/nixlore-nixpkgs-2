From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldb: Add Lua support
Date: Thu, 22 Sep 2022 17:04:23 +0000
Message-ID: <190908.c1255307782@nixpkgs.nixlore.dev>
In-Reply-To: <190908@nixpkgs.nixlore.dev>
References: <190908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190908#issuecomment-1255307782
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM changes should **always** be applied to the `git` version as well (unless the changes only target old LLVM versions) - otherwise those changes will be missing in future LLVM versions as we package new major releases based on the current state of the `git` version.

Apart from that changes are usually applied to all LLVM versions that supported (as @SuperSandro2000 already stated). That seems best practice but I think that it would also be acceptable (but likely less desirable) to only target the latest stable release and `git` version.

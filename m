From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: init at 2.2
Date: Fri, 07 Jan 2022 08:13:09 +0000
Message-ID: <153014.c1007217189@nixpkgs.nixlore.dev>
In-Reply-To: <153014@nixpkgs.nixlore.dev>
References: <153014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153014#issuecomment-1007217189
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it does not build on aarch64. Upstream does not support 32bits x86 platforms either apparently.
We should add `platforms = [ "x86_64-linux" ];` in the meta block so Hydra won't spend time and resources trying to build it on unsupported platforms.

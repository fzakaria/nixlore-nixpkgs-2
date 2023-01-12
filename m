From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 12 Jan 2023 19:39:42 +0000
Message-ID: <192086.c1380915633@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1380915633
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is also a problem currently, and will continue to be a problem with wrappers no matter what naming scheme we choose.

Well… this should not be a problem if we patch the interpreter or (for scripts only) if we directly add the wrapper at the beginning of the script (this last option may still be of interest, in particular for scripts called with `python myscript` instead of `./myscript`… except if we patch `python` to first check if the argument is a script file).

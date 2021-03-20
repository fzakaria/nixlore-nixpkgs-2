From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.18.0 -> 0.19.0
Date: Sat, 20 Mar 2021 17:05:05 +0000
Message-ID: <117043.c803413157@nixpkgs.nixlore.dev>
In-Reply-To: <117043@nixpkgs.nixlore.dev>
References: <117043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117043#issuecomment-803413157
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is in-scope for this bump, but one problem I noticed with linuxPackages.bcc is that when using it as a python module, it seemed like there were some import runtime dependencies on `bzip2` (and maybe something else) being on the `PATH` that were not encoded in the bcc nix expression. I noticed this in the context of this script: https://github.com/rmcgibbo/oom-enospc-notify

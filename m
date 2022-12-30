From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-22.11 - iteration 2 - 2022-12-19
Date: Fri, 30 Dec 2022 11:15:13 +0000
Message-ID: <206838.c1367864862@nixpkgs.nixlore.dev>
In-Reply-To: <206838@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838#issuecomment-1367864862
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/darwin-maintainers aarch64-darwin bootstrap fails https://hydra.nixos.org/log/p8b0pfg96qgmw2ygzp5a8jm4nq3ifcxi-libcxxabi-aarch64-apple-darwin-11.1.0.drv

Did you perhaps link a build from a different branch by accident? I cannot find the build for this log on Hydra. Here's the successful build for libcxxabi on this branch: https://hydra.nixos.org/build/202487295/nixlog/13

But the aarch64-darwin bootstrap still fails later on, unfortunately. I understand it's been broken for a while, and the job was only recently re-enabled, so we're now slowly working through a backlog of failures. I'm not sure yet what's required to fix the remaining failures, and if it's something we can backport to 22.11.

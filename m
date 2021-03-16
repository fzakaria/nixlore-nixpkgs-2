From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Tue, 16 Mar 2021 16:41:43 +0000
Message-ID: <105896.c800425213@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#issuecomment-800425213
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed this PR to use `runCommand` instead following the suggestion from @dasJ. I also changed the target branch to `master` because no rebuilds would happen with this approach.

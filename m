From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `58227ccc`
Date: Fri, 23 Jun 2023 03:36:58 +0000
Message-ID: <219147.c1603638588@nixpkgs.nixlore.dev>
In-Reply-To: <219147@nixpkgs.nixlore.dev>
References: <219147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1603638588
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdagilliland looks like process is being killed 

how much RAM do you have ? also check dmesg or journalctl to check if its OOM killer

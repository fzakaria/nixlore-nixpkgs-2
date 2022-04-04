From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:44:24 +0000
Message-ID: <167016.c1087176066@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087176066
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, I'm working on 
* Fixing builds of all the redist packages
* Then, switching the cuda-samples tests to use the redist packages

Perhaps we should start a TODO list:
- [ ] Build all redist packages successfully
- [ ] Figure out a way to avoid `autoPatchelfIgnoreMissingDeps = true;` (https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841408872)
- [x] Rebase onto a more recent `master` commit. Some merge conflicts atm.
- [x] Support multiple `cudnn`, `cutensor` versions
- [x] Switch to `cudaPackages`

Perhaps other things I'm forgetting?

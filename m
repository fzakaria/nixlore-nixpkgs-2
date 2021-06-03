From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git: init at 12.0.0
Date: Thu, 03 Jun 2021 18:45:39 +0000
Message-ID: <120780.c854095962@nixpkgs.nixlore.dev>
In-Reply-To: <120780@nixpkgs.nixlore.dev>
References: <120780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120780#issuecomment-854095962
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've re-copied the current `llvmPackages_12` from `master` and cherry-picked my 2nd commit (+ resolved the conflicts).

The `src = runCommand "${pname}-src}" {} "take just what we need from ${src}";` part that you've mentioned in https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-828561843 is still missing though.
I'm fine with any of these three options:
- We merge this PR as it is (potentially implementing that part later)
- You have time and motivation to implement it
- I close this PR (i.e. no `llvmPackages_git`)

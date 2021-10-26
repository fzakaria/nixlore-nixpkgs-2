From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Tue, 26 Oct 2021 14:37:32 +0000
Message-ID: <141684.c952007077@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-952007077
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I'm completely irritated now. ~~Maybe the build server I'm using doesn't exhibit the bug... will need to investigate further. Maybe it just breaks with nix-2.5pre and flake commands?~~

I **think** the peertube issue is fixed in coreutils master (still rebuilding a verification though). 
I think this could be verified with https://github.com/NixOS/nixpkgs/compare/staging-next...mohe2015:staging-coreutils-regression:
```
git clone --branch staging-coreutils-regression --depth 1 https://github.com/mohe2015/nixpkgs/
cd nixpkgs
nix-shell -p nixUnstable
nix-build --max-jobs 16 -A peertube
```

I'm still quite a beginner with parts so deep in the core so maybe I'm wrong.

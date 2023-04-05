From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Wed, 05 Apr 2023 16:08:34 +0000
Message-ID: <224819.c1497758785@nixpkgs.nixlore.dev>
In-Reply-To: <224819@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#issuecomment-1497758785
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the package builds, but the result is empty:

Hey @IndeedNotJames I'm not sure what I'm missing here. I checked it locally as well and the binary is missing. In the first attempt, I was only looking for successful builds and once it was successful, I raised a PR. Can you please guide me here or give me a reference for this? 

I tried the same with previous version and that seems to be working. 
```bash
$ tree /nix/store/l2wd1jsm86x4c1g8sr5nmk8i172c6ryf-kubectl-gadget-0.14.0
/nix/store/l2wd1jsm86x4c1g8sr5nmk8i172c6ryf-kubectl-gadget-0.14.0
└── bin
    └── kubectl-gadget

1 directory, 1 file
```

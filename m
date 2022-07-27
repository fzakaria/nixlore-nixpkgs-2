From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: remove leaveDotGit=true
Date: Wed, 27 Jul 2022 18:21:41 +0000
Message-ID: <180079.r1053003394@nixpkgs.nixlore.dev>
In-Reply-To: <180079@nixpkgs.nixlore.dev>
References: <180079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180079#pullrequestreview-1053003394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirm this fixes the issue.
```
nix-build -QA git-lfs.src --check
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>

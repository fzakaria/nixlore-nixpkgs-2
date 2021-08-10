From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 10 Aug 2021 07:36:39 +0000
Message-ID: <131928.c895801817@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-895801817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Channel blockers through some tests (if merged, not visible above):
> 
> * [x]  [hydra.nixos.org/job/nixpkgs/staging-next/mailutils.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/staging-next/mailutils.x86_64-linux)
> * [x]  [hydra.nixos.org/job/nixpkgs/staging-next/rpm.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/staging-next/rpm.x86_64-linux)

Both fail with

```
 /nix/store/56c1fr54c9613hhaf4bpbs7a6drm7hrb-coreutils-8.32/bin/mkdir -p '/nix/store/6shwpgha1ghyik2mawcp7c6a632cihk3-python3-3.9.6/lib/python3.9/site-packages/mailutils'
/nix/store/56c1fr54c9613hhaf4bpbs7a6drm7hrb-coreutils-8.32/bin/mkdir: cannot create directory '/nix/store/6shwpgha1ghyik2mawcp7c6a632cihk3-python3-3.9.6/lib/python3.9/site-packages/mailutils': Permission denied
```

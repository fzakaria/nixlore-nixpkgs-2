From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 7.3.0 -> 7.4.0
Date: Sat, 10 Apr 2021 11:50:52 +0000
Message-ID: <119002.r632914422@nixpkgs.nixlore.dev>
In-Reply-To: <119002@nixpkgs.nixlore.dev>
References: <119002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119002#pullrequestreview-632914422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119002#issuecomment-817123004)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119002]$ ./results/gitleaks/bin/gitleaks -p /home/fab/python-mystrom/
INFO[0000] opening /home/fab/python-mystrom/            
INFO[0000] scan time: 324 milliseconds 271 microseconds 
INFO[0000] commits scanned: 180                         
INFO[0000] No leaks found 
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

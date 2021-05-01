From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.0.1 -> 4.1.0
Date: Sat, 01 May 2021 14:23:27 +0000
Message-ID: <121355.r649791470@nixpkgs.nixlore.dev>
In-Reply-To: <121355@nixpkgs.nixlore.dev>
References: <121355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121355#pullrequestreview-649791470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121355#issuecomment-830634710)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121355]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org
[...]
cache.nixos.org
hydra.nixos.org
cache-fastly.nixos.org
nixos.org
status.nixos.org
search.nixos.org                                                                                                                                                                                         
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.0.3 -> 6.0.5
Date: Tue, 07 Jul 2020 08:05:46 +0000
Message-ID: <92553.r443655769@nixpkgs.nixlore.dev>
In-Reply-To: <92553@nixpkgs.nixlore.dev>
References: <92553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92553#pullrequestreview-443655769
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested.

Ran `nix-build nixos/tests/redis.nix` successfully.

Nix-review output:

```bash
https://github.com/NixOS/nixpkgs/pull/92553                                                                                                                                                                                                                                       
1 package failed to build:                                                                                                                                                                                                                                                        
python27Packages.remotecv                                                                                                                                                                                                                                                         
                                                                                                                                                                                                                                                                                  
8 packages built:                                                                                                                                                                                                                                                                 
python27Packages.pyres python27Packages.python-redis-lock python37Packages.pyres python37Packages.python-redis-lock python38Packages.pyres python38Packages.python-redis-lock redis suricata                                                                                      
```

`python27Packages.remotecv` is broken, so nothing new there.

Reviewed-by: lsix <lsix@users.noreply.github.com>

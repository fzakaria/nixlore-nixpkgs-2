From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Thu, 20 Aug 2020 06:03:00 +0000
Message-ID: <95824.c677236175@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-677236175
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the scipy version bound also needs to be relaxed:

```
Executing pipInstallPhase                                                                      
/build/tensorflow-2.3.0-python/dist /build/tensorflow-2.3.0-python         
Processing ./tensorflow-2.3.0-cp38-cp38-linux_x86_64.whl
ERROR: Could not find a version that satisfies the requirement scipy==1.4.1 (from tensorflow==2.3.0) (from versions: none)
ERROR: No matching distribution found for scipy==1.4.1 (from tensorflow==2.3.0)
builder for '/nix/store/wk0lcdb4cp8hhzdcp4ibqddzv2xkv85m-python3.8-tensorflow-2.3.0.drv' failed with exit code 1
error: build of '/nix/store/wk0lcdb4cp8hhzdcp4ibqddzv2xkv85m-python3.8-tensorflow-2.3.0.drv' failed
```

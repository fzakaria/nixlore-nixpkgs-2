From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Sat, 07 May 2022 15:11:40 +0000
Message-ID: <171874.c1120225684@nixpkgs.nixlore.dev>
In-Reply-To: <171874@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#issuecomment-1120225684
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/m7h17qkhwkv3xd99yxzh2hd474q2nhfa-python3.9-db-dtypes-1.0.0.drv' failed with exit code 1; last 10 log lines:
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/db-dtypes-1.0.0/dist /build/db-dtypes-1.0.0
  Processing ./db_dtypes-1.0.0-py2.py3-none-any.whl
  Requirement already satisfied: numpy<2.0dev,>=1.16.6 in /nix/store/sg2aipw35vvqhvmjdxqap2641vjzxmnm-python3.9-numpy-1.21.5/lib/python3.9/site-packages (from db-dtypes==1.0.0) (1.21.5)
  ERROR: Could not find a version that satisfies the requirement pyarrow<8.0dev,>=3.0.0 (from db-dtypes) (from versions: none)
  ERROR: No matching distribution found for pyarrow<8.0dev,>=3.0.0
  

```

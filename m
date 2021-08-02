From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emoji: 1.4.1 -> 1.4.2
Date: Mon, 02 Aug 2021 05:49:01 +0000
Message-ID: <132298.c890735261@nixpkgs.nixlore.dev>
In-Reply-To: <132298@nixpkgs.nixlore.dev>
References: <132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132298#issuecomment-890735261
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are failed builds. Not sure if caused by this change. Otherwise looks good.
```
builder for '/nix/store/s4yv1yfs1nml4s4mhp7rkbsggpc48bkq-python3.9-OctoPrint-1.5.3.drv' failed with exit code 1; last 10 log lines:
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./OctoPrint-1.5.3-py2.py3-none-any.whl
  Requirement already satisfied: sarge==0.1.5post0 in /nix/store/x26x8vhr9266dhad00z68bsqbgg7xkjm-python3.9-sarge-0.1.5.post0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (0.1.5.post0)
  Requirement already satisfied: psutil<6,>=5.7 in /nix/store/hnm6x0cw7m3nnsr2m3q0rlwk365ci9b4-python3.9-psutil-5.8.0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (5.8.0)
  Requirement already satisfied: rsa==4.0 in /nix/store/d2vy701jmp1jpija5m2ccrkzinbq0ry2-python3.9-rsa-4.0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (4.0)
  Requirement already satisfied: frozendict<2,>=1.2 in /nix/store/0jc6zwzjjrjimcmsrv5vccppcl6f4x14-python3.9-frozendict-1.2/lib/python3.9/site-packages (from OctoPrint==1.5.3) (1.2)
  ERROR: Could not find a version that satisfies the requirement markupsafe<2.0,>=1.1 (from octoprint) (from versions: none)
  ERROR: No matching distribution found for markupsafe<2.0,>=1.1
builder for '/nix/store/q9zl7i5lj9vwgzlpa8z2vgd3c5fzi8ag-homeassistant-2021.7.4.drv' failed with exit code 1; last 10 log lines:
      Call to deprecated create function Descriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
  DeprecationWarning:
      Call to deprecated create function FieldDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
  DeprecationWarning:
      Call to deprecated create function FieldDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
  DeprecationWarning:
      Call to deprecated create function FieldDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
  DeprecationWarning:
      Call to deprecated create function Descriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
  DEBUG:pyvera:DEBUG logging is ON
cannot build derivation '/nix/store/r1v7iwzmygy491sg6yiab1q6958lrqfn-review-shell.drv': 2 dependencies couldn't be built
error: build of '/nix/store/r1v7iwzmygy491sg6yiab1q6958lrqfn-review-shell.drv' failed
```

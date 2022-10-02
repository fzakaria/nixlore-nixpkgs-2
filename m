From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apache-beam: mark broken
Date: Sun, 02 Oct 2022 13:59:54 +0000
Message-ID: <193781.r1127649011@nixpkgs.nixlore.dev>
In-Reply-To: <193781@nixpkgs.nixlore.dev>
References: <193781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193781#pullrequestreview-1127649011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing some failures. Not sure if they are performance related but `nix-review` is already running for quite some time. 

```bash
[...]
error: 1 dependencies of derivation '/nix/store/26m4w0sg6ywf47c1klzfyabkgjrxfk0j-python3.9-tensorflow-datasets-4.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n6zzj1s8qzmvr1cgx9657yipzz2k61hc-python3.9-dm-sonnet-2.0.0.drv' failed to build
[1/11/15 built (1 failed), 17 copied (27.1/27.2 MiB), 11.9 MiB DL] building python3.10-apache-beam-2.41.0 (pytestCheckPhase): = 83 failed, 5050 passed, 932 skipped, 22 deselected, 898 warnings in 42685.04s (11:51:25) =
```

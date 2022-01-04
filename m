From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Tue, 04 Jan 2022 05:02:38 +0000
Message-ID: <150618.c1004530537@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1004530537
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `test/suite0009.janet` fails on macOS.

```
[0/1] Running all tests.
 1/11 test/suite0000.janet         OK              0.03s
 2/11 test/suite0002.janet         OK              0.02s
 3/11 test/suite0001.janet         OK              0.04s
 4/11 test/suite0003.janet         OK              0.03s
 5/11 test/suite0004.janet         OK              0.03s
 6/11 test/suite0005.janet         OK              0.03s
 7/11 test/suite0006.janet         OK              0.03s
 8/11 test/suite0008.janet         OK              0.03s
 9/11 test/suite0007.janet         OK              0.05s
10/11 test/suite0010.janet         OK              0.03s
11/11 test/suite0009.janet         TIMEOUT        30.02s   killed by signal 15 SIGTERM
>>> MALLOC_PERTURB_=216 /private/tmp/nix-build-janet-1.19.2.drv-0/source/build/janet /private/tmp/nix-build-janet-1.19.2.drv-0/source/build/../test/suite0009.janet
 ✀  
stderr:
Starting suite 9...



Summary of Failures:

11/11 test/suite0009.janet TIMEOUT        30.02s   killed by signal 15 SIGTERM


Ok:                 10  
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            1   
```

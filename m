From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package stressapptest
Date: Thu, 18 Feb 2021 10:09:52 +0000
Message-ID: <113403.c781233525@nixpkgs.nixlore.dev>
In-Reply-To: <113403@nixpkgs.nixlore.dev>
References: <113403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113403#issuecomment-781233525
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff worked no problem, thanks a lot!

```
~/Downloads/nixpkgs-stressapptest % stressapptest -M 1024
2021/02/18-11:10:05(CET) Log: Commandline - stressapptest -M 1024
2021/02/18-11:10:05(CET) Stats: SAT revision 1.0.9_autoconf, 64 bit binary
2021/02/18-11:10:05(CET) Log: nixbld @ localhost on Thu Feb 18 10:08:23 UTC 2021 from open source release
2021/02/18-11:10:05(CET) Log: 1 nodes, 4 cpus.
2021/02/18-11:10:05(CET) Log: Defaulting to 4 copy threads
2021/02/18-11:10:05(CET) Log: Prefer plain malloc memory allocation.
2021/02/18-11:10:05(CET) Log: Using mmap() allocation at 0x7fa970000000.
2021/02/18-11:10:05(CET) Stats: Starting SAT, 1024M, 20 seconds
2021/02/18-11:10:05(CET) Log: Region mask: 0x1
2021/02/18-11:10:15(CET) Log: Seconds remaining: 10
2021/02/18-11:10:25(CET) Stats: Found 0 hardware incidents
2021/02/18-11:10:25(CET) Stats: Completed: 159952.00M in 20.02s 7990.38MB/s, with 0 hardware incidents, 0 errors
2021/02/18-11:10:25(CET) Stats: Memory Copy: 159952.00M at 7997.33MB/s
2021/02/18-11:10:25(CET) Stats: File Copy: 0.00M at 0.00MB/s
2021/02/18-11:10:25(CET) Stats: Net Copy: 0.00M at 0.00MB/s
2021/02/18-11:10:25(CET) Stats: Data Check: 0.00M at 0.00MB/s
2021/02/18-11:10:25(CET) Stats: Invert Data: 0.00M at 0.00MB/s
2021/02/18-11:10:25(CET) Stats: Disk: 0.00M at 0.00MB/s
2021/02/18-11:10:25(CET)
2021/02/18-11:10:25(CET) Status: PASS - please verify no corrected errors
2021/02/18-11:10:25(CET)
stressapptest -M 1024  62.20s user 1.37s system 311% cpu 20.408 total
~/Downloads/nixpkgs-stressapptest %

```

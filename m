From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 14 Oct 2023 18:45:27 +0000
Message-ID: <260745.c1763123682@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1763123682
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build successfully on Xeon E5-2698 v4, observing the maximum occupid of memory is about 115 GB. Feel free to tell me if you need help on build machine. I sincerely and earnestly hope that this PR could be merged as soon as possible.

```
        Command being timed: "nix build github:autrimpo/nixpkgs/onnxruntime-gpu#onnxruntime --impure -v -L"
	User time (seconds): 27370.71
	System time (seconds): 4165.95
	Percent of CPU this job got: 5446%
	Elapsed (wall clock) time (h:mm:ss or m:ss): 9:39.01
	Average shared text size (kbytes): 0
	Average unshared data size (kbytes): 0
	Average stack size (kbytes): 0
	Average total size (kbytes): 0
	Maximum resident set size (kbytes): 1537296
	Average resident set size (kbytes): 0
	Major (requiring I/O) page faults: 0
	Minor (reclaiming a frame) page faults: 323537391
	Voluntary context switches: 134883
	Involuntary context switches: 1534347
	Swaps: 0
	File system inputs: 120
	File system outputs: 44641984
	Socket messages sent: 0
	Socket messages received: 0
	Signals delivered: 0
	Page size (bytes): 4096
	Exit status: 0
```

---

Github Action costs 1h 40 min: https://github.com/Cryolitia/nur-packages/actions/runs/6518871058/job/17704761978 , with my own version in [NUR](https://github.com/Cryolitia/nur-packages/blob/master/pkgs/MaaAssistantArknights/onnxruntime-cuda.nix)

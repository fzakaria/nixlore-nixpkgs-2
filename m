From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: 0.98 -> 1.00
Date: Tue, 24 Aug 2021 07:00:40 +0000
Message-ID: <135496.r736862332@nixpkgs.nixlore.dev>
In-Reply-To: <135496@nixpkgs.nixlore.dev>
References: <135496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135496#pullrequestreview-736862332
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135496#issuecomment-904375330)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135496]$ ./results/cpufetch/bin/cpufetch 

                                                              
                                                              
                                                              Name:              Intel Core Processor (Skylake, IBRS)
                                                              Hypervisor:        KVM
                                                              Microarchitecture: Skylake
                                                              Technology:        14nm
                                                              Max Frequency:     Unknown
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

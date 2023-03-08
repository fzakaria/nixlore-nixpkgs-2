From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 525.89.02 -> 530.30.02
Date: Wed, 08 Mar 2023 17:11:56 +0000
Message-ID: <218876.c1460520680@nixpkgs.nixlore.dev>
In-Reply-To: <218876@nixpkgs.nixlore.dev>
References: <218876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218876#issuecomment-1460520680
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running the beta driver and haven't run into any obvious problems, in addition here is the output of `nvidia-smi -q -d MEMORY` with the kernel parameter:
```console
Driver Version                            : 530.30.02
CUDA Version                              : 12.1

Attached GPUs                             : 1
GPU 00000000:01:00.0
    FB Memory Usage
        Total                             : 12288 MiB
        Reserved                          : 246 MiB
        Used                              : 2097 MiB
        Free                              : 9943 MiB
    BAR1 Memory Usage
        Total                             : 16384 MiB
        Used                              : 9 MiB
        Free                              : 16375 MiB

```

From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Thu, 03 Aug 2023 17:31:22 +0000
Message-ID: <131608.c1664367487@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-1664367487
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why this issue is "completed" if the P/R is not merged and docker support is still broken, even two years later...

```
❯ nvidia-docker run --gpus all nvidia/cuda:12.2.0-devel-ubuntu22.04  nvidia-smi --list-gpus

docker: Error response from daemon: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: nvidia-container-cli: initialization error: load library failed: libnvidia-ml.so.1: cannot open shared object file: no such file or directory: unknown.
ERRO[0000] error waiting for container: context canceled
```

@tailhook  @offlinehacker

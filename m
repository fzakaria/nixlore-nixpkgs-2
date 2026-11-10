From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia support in both docker and podman seems to be broken
Date: Tue, 10 Nov 2026 03:42:35 +0000
Message-ID: <136920.c6758340585@nixpkgs.nixlore.dev>
In-Reply-To: <136920@nixpkgs.nixlore.dev>
References: <136920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136920#issuecomment-6758340585
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use docker, but I think this is resolved on Podman

```bash
$ podman run --rm --device nvidia.com/gpu=all docker.io/library/postgres:17-alpine nvidia-smi -L
GPU 0: NVIDIA RTX 4000 SFF Ada Generation (UUID: GPU-37037c3f-65c8-ec4d-24a9-420204ad8026)
```

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Wed, 13 Apr 2022 00:18:28 +0000
Message-ID: <168380.c1097419675@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1097419675
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were supposed to be getting same errors with Nix 🤣 
Ok, how are you running the build? Mine is

```bash
❯ nix-build with-cuda.nix -A nvidia-thrust-cuda -A faissWithCuda.tests
/nix/store/r8lkyrq887c6b48im2pri0sih5n87l7y-nvidia-thrust-1.16.0
/nix/store/71cf9bmf1v4l3x56h65jrrjg5q97cwvs-python3.9-faiss-pytest-suite-1.7.2
/nix/store/iw9skl5hhz8dvics7ls4c0v44ha8valf-faiss-run-demos
```

...where `with-cuda.nix` imports `./.` with `config.cudaSupport = true`

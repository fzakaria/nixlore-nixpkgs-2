From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Mon, 06 Nov 2023 12:16:03 +0000
Message-ID: <257760.c1794692460@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1794692460
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed ollama from unstable and I am getting:
```
{"timestamp":1699272675,"level":"WARNING","function":"server_params_parse","line":1994,"message":"Not compiled with GPU offload support, --n-
gpu-layers option will be ignored. See main README.md for information on enabling GPU BLAS support","n_gpu_layers":-1}
```

Related upstream issues:
- https://github.com/jmorganca/ollama/issues/920
- https://github.com/jmorganca/ollama/issues/832
- https://github.com/jmorganca/ollama/issues/758

I am not sure, what's the issue. I have 11.8 toolkit running. Building ollama directly also doesn't seem to pickup the includes. I think this (https://github.com/jmorganca/ollama/pull/958) should finally fix it?

From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] python3Packages.tensorflow: add patches for many CVEs
Date: Sat, 08 Apr 2023 15:31:31 +0000
Message-ID: <224988.c1500915450@nixpkgs.nixlore.dev>
In-Reply-To: <224988@nixpkgs.nixlore.dev>
References: <224988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224988#issuecomment-1500915450
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on x86_64-darwin, and a built-in command produces help output:

```console
$ nix build github:NixOS/nixpkgs/pull/224988/head#python3Packages.tensorflow
$ ./result/bin/saved_model_cli --help
2023-04-08 11:30:17.299860: I tensorflow/core/platform/cpu_feature_guard.cc:193] This TensorFlow binary is optimized with oneAPI Deep Neural Network Library (oneDNN) to use the following CPU instructions in performance-critical operations:  SSE4.2 AVX AVX2 FMA
To enable them in other operations, rebuild TensorFlow with the appropriate compiler flags.
usage: saved_model_cli [-h] [-v] {show,run,scan,convert,aot_compile_cpu,freeze_model} ...

saved_model_cli: Command-line interface for SavedModel

options:
  -h, --help            show this help message and exit
  -v, --version         show program's version number and exit

commands:
  valid commands

  {show,run,scan,convert,aot_compile_cpu,freeze_model}
                        additional help
```

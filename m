From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Oct 2023 08:39:52 +0000
Message-ID: <197885.c1774700469@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1774700469
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Thanks for maintaining rocm for nix!

When I try to use `torchWithRocm` I got the following error:

```
MIOpen(HIP): Error [Compile] 'hiprtcCompileProgram(prog.get(), c_options.size(), c_options.data())' naive_conv.cpp: HIPRTC_ERROR_COMPILATION (6)
MIOpen(HIP): Error [BuildHip] HIPRTC status = HIPRTC_ERROR_COMPILATION (6), source file: naive_conv.cpp
MIOpen(HIP): Warning [BuildHip] hip runtime failed to load.
Error: Please provide architecture for which code is to be generated.
MIOpen Error: /build/source/src/hipoc/hipoc_program.cpp:304: Code object build failed. Source: naive_conv.cpp
```

Any idea what should be in the environment? I tried adding recent `meta.rocm-all` but it didn't help.

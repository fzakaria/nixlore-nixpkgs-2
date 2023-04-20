From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 20 Apr 2023 14:17:41 +0000
Message-ID: <227145.c1516412979@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1516412979
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samuela I am having trouble making the build succeed with cudaSupport = true.
Indeed, I get errors saying that external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc is not a directory. Do you think that we need to introduce more patches ?
I found an https://github.com/google/jax/issues/9534 you submitted related to the cuda build failing with clang. Is it somehow linked ?

Hmm, interesting... this may indeed be something along the lines of https://github.com/google/jax/issues/9534. Can you share the full logs?

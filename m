From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 18:15:02 +0000
Message-ID: <189217.c1234624401@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1234624401
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend using [autoAddOpenGLRunpathHook](https://cs.github.com/?scopeName=All+repos&scope=&q=autoaddopenglrunpathhook) if at all possible. If there are elements of CUDA required as well those are available in `cudaPackages` and can be included as `buildInputs`. You can check out eg the derivation of jaxlib, pytorch, and others to see some examples!

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Tue, 26 Dec 2023 19:49:06 +0000
Message-ID: <257760.c1869741410@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1869741410
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still work for you guys? I'm getting the following error:
> 
> > error: llama-cpp: exactly one  of openclSupport, openblasSupport and rocmSupport should be enabled
> 
> And removing the disable cublas option then complains about running an unsupported compiler version.

It stopped working for me so I removed the check altogether. Not sure what's the proper fix.

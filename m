From: "dltacube" <dltacube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Tue, 26 Dec 2023 20:34:11 +0000
Message-ID: <257760.c1869760151@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1869760151
X-GitHub-Login: dltacube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this still work for you guys? I'm getting the following error:
> > > error: llama-cpp: exactly one  of openclSupport, openblasSupport and rocmSupport should be enabled
> > 
> > 
> > And removing the disable cublas option then complains about running an unsupported compiler version.
> 
> It stopped working for me so I removed the check altogether. Not sure what's the proper fix.

So you're just using the CPU right? I removed the override and it installs just fine but holy hell is it slow lol. Must be some new configuration for llama-cpp I'm going to lookup if I have time later.

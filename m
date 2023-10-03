From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 03 Oct 2023 06:16:04 +0000
Message-ID: <258614.c1744277317@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1744277317
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This wouldn't help LLVM17 as that's already released but as a more general point, I wonder if we could get some of the patches that are carried by NixOS into LLVM itself so we don't face the issue of having to update them all the time? I'm not really familiar with what the patches that NixOS carries do but LLVM is generally happy to have some linux distribution specific stuff if it's necessary (there's some Gentoo specific stuff for example)

AIUI @Ericson2314 has been in the process of upstreaming our LLVM patches for a long time, but progress has been slow.

From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Fri, 21 Aug 2020 09:59:33 +0000
Message-ID: <95489.c678160575@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678160575
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sample code

Thanks! Both work on RX580.

> I found the problem with clinfo: I was using the clinfo from `rocm-opencl-runtime`, which links against libstdc++:

Ah, good catch. We should probably remove that from `rocm-opencl-runtime`'s output anyway. Any objections?

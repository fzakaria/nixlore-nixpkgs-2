From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 19:20:48 +0000
Message-ID: <175622.c1142552355@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142552355
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No ties to any specific kernel, transparent handling of older kernels. Libbpf is designed to be kernel-agnostic and work across multitude of kernel versions. It has built-in mechanisms to gracefully handle older kernels, that are missing some of the features, by working around or gracefully degrading functionality. Thus libbpf is not tied to a specific kernel version and can/should be packaged and versioned independently.

I suppose that means libbpf should be used from the mirror, then. I suppose any compat issues would be an upstream issue?

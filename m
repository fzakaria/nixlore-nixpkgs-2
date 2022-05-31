From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 18:50:28 +0000
Message-ID: <175622.c1142527283@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142527283
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compat issues I've heard about are in BPF programs in particular and compiler used on them to produce bytecode, not on libbpf version. Admittedly, we use relatively simple kernel side (simple AF_XDP) and delegate most work to user-space.

I would not be surprised if it was my bpf program that was the problem, but the error code I have seems to indicate the kernel generally doesn't support what I want? The goal I had was just to make sure (yay nix!).

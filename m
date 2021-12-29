From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Wed, 29 Dec 2021 08:07:58 +0000
Message-ID: <98942.c1002447956@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-1002447956
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just updated to latest nixos-unstable today with a turing GPU, and have power management and finegrained power management both enabled.
> 
> The card will completely power off when not in use in this circumstance and become invisible to the kernel unless you also enable the nvidia persistence daemon, which I found in the Nvidia docs. After doing this, offload works fine for X11, so unless I'm missing something, I think we can probably close this.
> 
> Actually, it might be better to reopen #90152 since the only thing not working is wayland native applications. I can offload xwayland programs just fine though, although Unigine Superposition still thought it was using the Intel card in this case, but based on the benchmark score, it was definitely using the Nvidia card.
> 
> This is probably an upstream issue though, and we'll probably have to wait for a driver level fix before we can offload wayland apps unfortunately.

NICE!

I haven't used my PRIME for some time now (on NVIDIA desktop for now), but I think we need to just give a update in the docs, especially a note about the Wayland thing, and we are ready to go :P

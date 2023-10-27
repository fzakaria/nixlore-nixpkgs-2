From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 27 Oct 2023 02:45:11 +0000
Message-ID: <256324.c1782201704@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1782201704
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `magma` is failing for me on an NVIDIA Jetson Orin NX with `cudaCapabilities = [ "8.7" ]`.

I just started running into this today; I wonder if it's because of the rebase I did earlier today.

For what it's worth, I'm running into it on all `aarch64-linux` builds with `cudaSupport = true`, regardless of whether I'm targeting Jetson or not.

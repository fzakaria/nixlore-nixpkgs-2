From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Thu, 25 May 2023 23:58:44 +0000
Message-ID: <234097.c1563643566@nixpkgs.nixlore.dev>
In-Reply-To: <234097@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#issuecomment-1563643566
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234097 --extra-nixpkgs-config '{ config = { allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; }; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

---

Output is empty, which is expected given that this doesn't allow new things to build, it just prohibits things which shouldn't have built anyway.

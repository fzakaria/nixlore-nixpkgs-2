From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:40:59 +0000
Message-ID: <205351.r1212214503@nixpkgs.nixlore.dev>
In-Reply-To: <205351@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#pullrequestreview-1212214503
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @jmillerpdt, thanks so much for contributing this! It will be a step forward for the CUDA ecosystem on Nix!

I have two quibbles:
1. `config.cudaRemoveStatic` appears to have only a single user, obviating its utility as a shared `config` flag.
2. In a few packages the ability to customize `cudaCapabilities` via an argument has been removed. This is something we don't want to lose. Instead we should keep the `cudaCapabilities` arguments where they exist and have them default to `defaultCudaCapabilities` (or whatever else is most appropriate).

Again, great work! Excited to get this merged

From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: factor out VM functionality
Date: Tue, 19 Sep 2023 05:30:49 +0000
Message-ID: <139788.c1724854651@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788#issuecomment-1724854651
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm interested in the same kind of backend as @danielfullmer: running tests on physical machines instead of VMs. Unfortunately, for the specific hardware that I'm thinking of, the implementation would be too specific to be in nixpkgs, in my opinion (powerpc64 only, netboot with u-boot, having to upload fpga bitstreams, etc.). I also won't have the time to provide such backend for a while...

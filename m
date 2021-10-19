From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 8.32 -> 9.0
Date: Tue, 19 Oct 2021 01:11:13 +0000
Message-ID: <139541.c946285746@nixpkgs.nixlore.dev>
In-Reply-To: <139541@nixpkgs.nixlore.dev>
References: <139541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139541#issuecomment-946285746
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed some Go packages were segfaulting in https://github.com/NixOS/nixpkgs/pull/141684, and the segfaults reproduce locally. I bisected the `jx` failure https://hydra.nixos.org/build/156019589 to this bump. Any ideas?

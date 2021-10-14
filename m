From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Thu, 14 Oct 2021 09:46:37 +0000
Message-ID: <141596.c943194367@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-943194367
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the same issue when running a [basic nixos-test](https://github.com/yaxitech/ragenix/blob/882cc1cfd54bc060578d218fdd724d3bf890f99d/flake.nix#L213-L243) from a virtualized host, e.g., a GitHub Actions runner (example for timed out run [here](https://github.com/yaxitech/ragenix/runs/3781108823?check_suite_focus=true#step:5:1753)). It works fine for revisions before merging #135877.

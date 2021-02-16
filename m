From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: failed to get rootfs info: failed to get device for dir "/var/lib/kubelet": could not find device with major: 0, minor: 28 in cached partitions map
Date: Tue, 16 Feb 2021 19:39:39 +0000
Message-ID: <109471.c780071856@nixpkgs.nixlore.dev>
In-Reply-To: <109471@nixpkgs.nixlore.dev>
References: <109471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109471#issuecomment-780071856
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras Are you using btrfs as the backing filesystem? If yes I think https://github.com/kubernetes/kubernetes/issues/94335 could be the reason.

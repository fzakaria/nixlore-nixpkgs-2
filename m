From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: 0.13.0 -> unstable-2020-10
Date: Sat, 09 Jan 2021 00:39:00 +0000
Message-ID: <108822.rc554261888@nixpkgs.nixlore.dev>
In-Reply-To: <108822.patch.eabc2286e371@nixpkgs.nixlore.dev>
References: <108822@nixpkgs.nixlore.dev> <108822.patch.eabc2286e371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108822#discussion_r554261888
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-cluster/test.patch b/pkgs/applications/networking/ipfs-cluster/test.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 521e754..cf0d777 100644
> +--- a/peer_manager_test.go
> ++++ b/peer_manager_test.go
> +@@ -76,6 +76,7 @@ func clusterAddr(c *Cluster) ma.Multiaddr {
> + }
> + 
> + func TestClustersPeerAdd(t *testing.T) {
> ++	t.Skip("test is disabld by nixos")

Are you sure this one's necessary? I just added `doCheck = true` to my system (https://github.com/bqv/nixrc/blob/live/overlays/ipfs-cluster.nix) and they all passed, I think the update fixes them.

FYI I'm on the same commit

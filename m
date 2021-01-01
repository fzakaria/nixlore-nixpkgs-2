From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove trailing whitespace
Date: Fri, 01 Jan 2021 13:00:55 +0000
Message-ID: <108118.rc550766574@nixpkgs.nixlore.dev>
In-Reply-To: <108118.rc550766543@nixpkgs.nixlore.dev>
References: <108118@nixpkgs.nixlore.dev> <108118.rc550766543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108118#discussion_r550766574
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
> @@ -162,19 +162,19 @@ in {
>      # NOTE: please keep in mind that the trailing whitespaces in the following strings
>      # are intentional as the output is compared against the raw `iproute2`-output.
>      client_ipv4_table = """
> -    192.168.1.2 dev vrf1 proto static metric 100

Thanks! Resolved.

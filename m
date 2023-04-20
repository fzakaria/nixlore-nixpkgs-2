From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] tcpdump: 4.99.1 -> 4.99.4
Date: Thu, 20 Apr 2023 23:12:09 +0000
Message-ID: <226691.r1394868163@nixpkgs.nixlore.dev>
In-Reply-To: <226691@nixpkgs.nixlore.dev>
References: <226691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226691#pullrequestreview-1394868163
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `tcpreplay` and `python3Packages.scapy` on macos 10.15 & nixos x86_64. Ran `nixosTests.libreswan` and `nixosTests.keepalived` which both use `tcpdump` internally.

Reviewed-by: risicle <risicle@users.noreply.github.com>

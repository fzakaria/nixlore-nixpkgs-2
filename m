From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 10 Apr 2022 12:15:34 +0000
Message-ID: <165883.c1094259530@nixpkgs.nixlore.dev>
In-Reply-To: <165883@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#issuecomment-1094259530
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a couple of hardening flags now. These are not very fine grained for now, the problem here is that openconnect is built to function with a wide range of proprietary VPNs, and stricter hardening like ProtectKernelTunables might break some edge use cases.

From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing virt-manager failed due to spice-gtk dependency (python pyparsing failed to find during building)
Date: Sun, 20 Feb 2022 18:28:37 +0000
Message-ID: <161074.c1046295067@nixpkgs.nixlore.dev>
In-Reply-To: <161074@nixpkgs.nixlore.dev>
References: <161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161074#issuecomment-1046295067
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duplicate of #159270. The issue is resolved on `master`, but `nixos-unstable` has been stuck for a bit because of an unrelated issue. In the meantime, please consider switching to `nixos-unstable-small`, or applying the patch yourself.

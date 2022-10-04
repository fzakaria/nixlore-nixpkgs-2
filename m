From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libvirtd zfs storage
Date: Tue, 04 Oct 2022 16:00:22 +0000
Message-ID: <191552.c1267227247@nixpkgs.nixlore.dev>
In-Reply-To: <191552@nixpkgs.nixlore.dev>
References: <191552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191552#issuecomment-1267227247
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused a build failure on darwin; see https://github.com/NixOS/nixpkgs/pull/194439.
Conditionally removing the patch seems harmless. Could you confirm?

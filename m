From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid opcode in libtiledb.so.2.8
Date: Wed, 26 Jul 2023 11:37:00 +0000
Message-ID: <245400.c1651628245@nixpkgs.nixlore.dev>
In-Reply-To: <245400@nixpkgs.nixlore.dev>
References: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400#issuecomment-1651628245
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As additional info, this issue does not happen on all machines. We encountered this mainly on VMs. One deployment was in a VMWare cluster and the other in an OpenStack environment of a public cloud.
Furthermore, we did not have this issue with NixOS 22.11. We hit this issue while trying to upgrade to 23.05.

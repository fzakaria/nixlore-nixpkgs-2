From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Sat, 22 Aug 2020 05:46:31 +0000
Message-ID: <95489.c678599016@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678599016
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm porting the patches to the overlay, and I think the `rocminfo` upgrade is missing here. The sha256 for 3.7.0 is `0yc6z0migxzw3l12vbvq1sww3cmwl8flbj5a2vj2fnpdxkkqfgsl`.

We currently do not have `rocminfo`, but I did forget `rocm-smi`.

Are we happy with merging this now, or do we want to wait to see what is happening on the Navi front? Since Navi is not officially supported yet, I think we should probably merge it. Then 3.7.0 will also be in NixOS 20.09.

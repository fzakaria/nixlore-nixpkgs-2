From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Thu, 21 Jan 2021 15:08:34 +0000
Message-ID: <108725.c764708397@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-764708397
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point! Actually, this patch has been part of OpenWRT long before 5.8 and I'd assume it also works for versions <5.8. I just introduced the "at least 5.8" requirement as this is the kernel version of OpenWRT for the commit the patch relates to and I didn't test any version before. I didn't consider it's worth it for the reasons you mentioned.

Regarding the compatibility with 5.10.x: No worries, it works as a charm so far :)
> Tested with a Compex WLE900VX (Qualcomm Atheros QCA986x/988x 802.11ac) on NixOS master running Linux 5.10.5.

I depend on this patch (my wifi router runs NixOS). Therefore, I can commit to maintain this patch (best-effort, of course).

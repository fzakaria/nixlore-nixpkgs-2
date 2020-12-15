From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 18:18:33 +0000
Message-ID: <106888.c745473339@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-745473339
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the license, it would make more sense (than before) to have optixSupport as a separate setting, since the cudaSupport doesn't affect the license. Not sure if I have convinced myself though. Any opinions? Personally, I still vote to merge it with cudaSupport.

I'm working on the changes, and they should be online soon

EDIT: Another idea could be to make optixSupport follow cudaSupport by default (as @InternetUnexplorer proposed), that way it would be possible to have cudaSupport enabled while still having a free license. But again, I don't think that that user base would be enormous.

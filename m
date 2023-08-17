From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Thu, 17 Aug 2023 18:37:26 +0000
Message-ID: <249596.c1682778539@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682778539
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading some more, I believe `oneVPL` can dispatch back to `intel-media-sdk` as well:

> oneVPL dispatcher can work with the Intel® Media SDK GPU runtime to support legacy GPUs and the Intel® VPL GPU implementation for newer GPUs.
> 
> Source: https://www.intel.com/content/www/us/en/docs/onevpl/upgrade-from-msdk/2023-1/onevpl-hardware-support-details.html

So when applications are ready to switch over to `oneVPL` we can still support old hardware by ensuring `intel-media-sdk` is on the system.

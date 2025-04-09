From: "firewalkwithm3" <firewalkwithm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Wed, 09 Apr 2025 23:35:26 +0000
Message-ID: <235147.c2791196957@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2791196957
X-GitHub-Login: firewalkwithm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated Pixelfed to v1.12.5, it threw errors because the patch by [@Tom-Hubrecht](https://github.com/Tom-Hubrecht) could not be applied. Removing the override for the patch made it obvious the bug described in this issue is no longer existing. Uploading an image after rebuild worked flawlessly.
> 
> Could someone who was also applying this patch confirm? I guess it's because of [this change to upstream](https://github.com/pixelfed/pixelfed/pull/5765). Thanks!

v1.12.5 is working without a patch for me too.

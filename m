From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 02:55:43 +0000
Message-ID: <203641.c1336663120@nixpkgs.nixlore.dev>
In-Reply-To: <203641@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#issuecomment-1336663120
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it would be better if this fully owns the fact it's adding more to the technical debt, with the goal to make the tests we need better. And then that instead of breaking out chunks _from this implementation_, we use the time this buys us to properly investigate options forward for disk image generation.
> 
> Note that I'm not saying this while doing nothing. Within three projects of mine, I have already started stumbling and hitting my face against either bad starts or thorny problems.

Fair, I see your point. 

Nevertheless, do you think it's futile spending time on making these images more deterministic?

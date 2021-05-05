From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Wed, 05 May 2021 22:01:34 +0000
Message-ID: <121834.c833071491@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-833071491
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping! Was USB boot support the only reason to use RPI specific kernel? I'm a bit surprised that won't be needed anymore.

If I understand your description correctly, once #121720 is merged, this can be merged as well and generic aarch64 image will work fine on rpi4.

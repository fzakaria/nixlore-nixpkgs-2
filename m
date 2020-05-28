From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Calculate sha256 on the fly on dockerTools.buildLayeredImage
Date: Thu, 28 May 2020 08:52:27 +0000
Message-ID: <89075.c635210456@nixpkgs.nixlore.dev>
In-Reply-To: <89075@nixpkgs.nixlore.dev>
References: <89075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89075#issuecomment-635210456
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @nlewo.

> * are you sure it is related to this patchset? Can you confirm you are not able reproduce without this patch?

I think so. The error is not deterministic, so I can't be 100% sure, but I ran things without this patch multiple times and couldn't reproduce the error.

> * is it always on layer 0?

No, I just got the same error for layer 6.

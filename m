From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable display core support for all amd gpus
Date: Wed, 13 Jan 2021 04:15:08 +0000
Message-ID: <109105.c759194043@nixpkgs.nixlore.dev>
In-Reply-To: <109105@nixpkgs.nixlore.dev>
References: <109105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109105#issuecomment-759194043
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you explain why the whenBetween's are needed

I don't want to introduce configs that is unavailable to the building kernel's version.
For example, after kernel 5.6 `DRM_AMD_DC_DCN2_1` no longer exists and DC support is enabled by default for these devices.

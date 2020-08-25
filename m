From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos boot extra-utils: ensure we use working lvm2
Date: Tue, 25 Aug 2020 19:44:28 +0000
Message-ID: <96290.c680232844@nixpkgs.nixlore.dev>
In-Reply-To: <96290@nixpkgs.nixlore.dev>
References: <96290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96290#issuecomment-680232844
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that if we use the less featurful one, `dmsetup` won't load due to missing symbol(s).  EDIT: so one alternative would be to have both/all without udev support (for initrd), if I get you right.

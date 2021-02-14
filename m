From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 20:52:36 +0000
Message-ID: <113151.c778840149@nixpkgs.nixlore.dev>
In-Reply-To: <113151@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#issuecomment-778840149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how useful pciutils is on other platforms (e.g. darwin), but hwdata is just fixed-output data, so I can't see why it should be using such a restricted `meta.platforms`.

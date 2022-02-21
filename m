From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Mon, 21 Feb 2022 18:10:30 +0000
Message-ID: <161070.c1047127323@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1047127323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We certainly had cases of the installer tests discovering real issues that were unrelated to the ISOs, though maybe losing those would not be a big deal.  EDIT: ah, installer tests apparently don't use ISOs, so I suppose it's just the boot tests in this PR.

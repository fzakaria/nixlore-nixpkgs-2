From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libffi: disable new static trampolines feature
Date: Sun, 15 Aug 2021 01:44:44 +0000
Message-ID: <133821.c898981908@nixpkgs.nixlore.dev>
In-Reply-To: <133821@nixpkgs.nixlore.dev>
References: <133821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133821#issuecomment-898981908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to only only keep the old one during bootstrapping (where it apparently didn't cause any problems) or some other approaches, but I didn't want to complicate this.

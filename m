From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Set datadir so that the path to the DriConf defaults is correct
Date: Sun, 07 Jun 2020 17:44:11 +0000
Message-ID: <89657.c640254175@nixpkgs.nixlore.dev>
In-Reply-To: <89657@nixpkgs.nixlore.dev>
References: <89657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89657#issuecomment-640254175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not the other way around?  `drirc.d` seems tiny, so change nothing except for moving it into the directory where it's searched?  (within `$out`)

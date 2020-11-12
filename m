From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] glibc: 2.31 -> 2.31-somethingIKnowNotWhatYet [20.09]
Date: Thu, 12 Nov 2020 16:32:53 +0000
Message-ID: <103539.c726189245@nixpkgs.nixlore.dev>
In-Reply-To: <103539@nixpkgs.nixlore.dev>
References: <103539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103539#issuecomment-726189245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly confident that we don't want to upgrade glibc on a stable release.  I think the best alternative is to use recent 2.31 branch from upstream.  They surely are better at backporting than any of us.

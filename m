From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Fri, 15 Jan 2021 07:32:05 +0000
Message-ID: <97370.c760709294@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-760709294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that changes in pname break `nix-env` quite a bit due to "audacity" and "audacity-gtk2" not being considered the same package, so I think it's better to minimize them.  (Perhaps the default variant shouldn't have the suffix?)  Based on your usage, you'll either miss the update or try to have both at once (which usually results into collision).

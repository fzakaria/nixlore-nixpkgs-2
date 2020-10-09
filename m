From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ability to configure executable for redshift service
Date: Fri, 09 Oct 2020 07:06:22 +0000
Message-ID: <99019.c706011341@nixpkgs.nixlore.dev>
In-Reply-To: <99019@nixpkgs.nixlore.dev>
References: <99019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99019#issuecomment-706011341
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rissson is your suggestion to make the `executable` parameter default to `${cfg.package}/bin/redshift` and then use that in the `ExecStart`?

Do you know of any other examples of something similar to this? (I'm new to this, so I don't really know where to look.)

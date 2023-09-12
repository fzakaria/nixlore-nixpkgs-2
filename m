From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: cherry-pick suspected upstream fix for CVE-2023-4863
Date: Tue, 12 Sep 2023 16:05:50 +0000
Message-ID: <254775.c1716014033@nixpkgs.nixlore.dev>
In-Reply-To: <254775@nixpkgs.nixlore.dev>
References: <254775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254775#issuecomment-1716014033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming nontrivial security concerns, `staging-next` is a good choice for this amount of rebuilds (~30k total last time) &ndash; at least in the current situation.  _I haven't reviewed the patch (backport)._

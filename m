From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: inline patch to improve reproducibility
Date: Tue, 05 Apr 2022 17:24:39 +0000
Message-ID: <167346.c1089081707@nixpkgs.nixlore.dev>
In-Reply-To: <167346@nixpkgs.nixlore.dev>
References: <167346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167346#issuecomment-1089081707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this.  The three installer tests build now without this PR, after adding `kmod.dev`.  EDIT: I mean, at least _not_ to be merged immediately to `staging-next`, due to the rebuild amount.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: updates
Date: Fri, 05 Jun 2020 04:42:48 +0000
Message-ID: <89438.c639254870@nixpkgs.nixlore.dev>
In-Reply-To: <89438@nixpkgs.nixlore.dev>
References: <89438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89438#issuecomment-639254870
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the `nss` bump to staging now.  This still does not prevent us from skipping the wait in case the staging-next cycle gets stuck on some hard-to-solve problem.  (I pushed with non-SRI hash, although that change perhaps wasn't really required.)  Actually, this time I see no "critical" security problems, so it seems to be less important than usual :-)

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Mon, 21 Mar 2022 06:11:57 +0000
Message-ID: <146275.r915280883@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#pullrequestreview-915280883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is this syntax right?  My bash (ran by hand) does not agree.
> bash: 3: No such file or directory

With using `-le` this sounds OK.  It's unclear to me why originally the condition was written this way (the commit ec5b66eb4 does not indicate), but perhaps there really wasn't any reason beyond what's mentioned here.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Mon, 26 Oct 2020 07:08:38 +0000
Message-ID: <101207.c716352633@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716352633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can't see that as an easy way.  Most of those commits didn't originate on the `staging-next` branch but `staging`.  If we only had two branches participating in this problem, it would've been relatively easy (revert + merge + re-revert), but there are three of them.  With that plan we'd probably want to also rebase part of the `staging` history, but it seems actually quite common to file pull requests against `staging`...  overall I'd prefer to avoid history rewriting on these three branches; it feels less risky that way.

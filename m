From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: fix infinite recursion in staging-next
Date: Sun, 15 Oct 2023 11:38:27 +0000
Message-ID: <260963.c1763362753@nixpkgs.nixlore.dev>
In-Reply-To: <260963@nixpkgs.nixlore.dev>
References: <260963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260963#issuecomment-1763362753
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recursion issue had been reverted/solved, so I think the main expected benefit of this PR should be in adding those frameworks, which supposedly fixes [some issues with macOS 14](https://github.com/curl/curl/issues/11893)?

Those issues were reported with 8.3.0 which we already had in nixpkgs master, so let's not be hasty here and keep the current `staging-next` iteration without this nontrivial change?  Hopefully it could get better review thanks to that.  (I expect it's still desirable to catch 23.11.)

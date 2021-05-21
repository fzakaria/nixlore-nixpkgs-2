From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 21 May 2021 17:50:19 +0000
Message-ID: <123279.c846133433@nixpkgs.nixlore.dev>
In-Reply-To: <123279@nixpkgs.nixlore.dev>
References: <123279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123279#issuecomment-846133433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the immediate course of action will be:

- get #123886 merged to fix firefox build on staging-next
- get #123890 into staging, eventually cherry-pick
- branch-off hopefully tomorrow, when remaining darwin rebuilds aren't severe.
- cherry-pick relevant fixes into `21.05-staging`

Release is scheduled to be done by next week.

@grahamc for next release, we should really increase the x86_64-darwin compute going into ZHF, if they are going to be included in jobsets which will determine merge-ability :)

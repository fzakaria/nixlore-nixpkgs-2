From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Fri, 04 Nov 2022 11:32:48 +0000
Message-ID: <199504.c1303297568@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1303297568
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two thoughts about this PR.

As a professional, I'm not sure we should automatically resolve this. Fundamentally we have a conflict between two pieces of software wanting to set this value. Maybe the error the user experiences indicates they should stop and think about this.

As a hobbyist, practically this error doesn't matter at all and I'm just setting these values because the software wants me to. It's my homelab and not doing anything really important so I don't need to be bothered with this. Something like `mkAtLeast` will solve my problem.

---

If we take your proposed action we hurt one group of people. If we do not take any action we hurt the other group of people.

These are initial thoughts... I'll consider this some more and post back.

🤔

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 12:19:18 +0000
Message-ID: <141684.c950867985@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-950867985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stupid proprietary darwin strikes again. Just give it its old coreutils and be done with it. I am sick of darwin holding important and not so much important updates back and slowing down linux development by way to much.

> I would suggest reverting that commit for now a888c0d unless anybody has an idea of what to fix.

That is the exact problem darwin is having: a lack of knowledge and people. This staging-next PR is open for 11 (!) days now and only in the last two days someone found the time to check and debug if the rust ecosystem is working at all. We don't need to pretend anything, we can't support darwin with the current man power.

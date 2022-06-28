From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] awscli2: 2.5.6 -> 2.7.9
Date: Tue, 28 Jun 2022 03:30:58 +0000
Message-ID: <179393.c1168177580@nixpkgs.nixlore.dev>
In-Reply-To: <179393@nixpkgs.nixlore.dev>
References: <179393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179393#issuecomment-1168177580
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000: it looks like we both missed the failed backport in #177953, so I am just grabbing all the intervening commits and backporting them all (which does apply cleanly). Happy to squash them if you would rather this be a single atomic change.

Well crapy, thanks for noticing it, I'm going to check Postgres as well, they all are critical to backport.

I have no problem to make multiples commit, but this will be needed to be accepted by someone with merge superpowers :P 

For future reference https://github.com/NixOS/nixpkgs/pull/177953#issuecomment-1158477365

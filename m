From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio{,-headless}-experimental: 0.18.29 -> 0.18.30
Date: Mon, 08 Jun 2020 13:44:19 +0000
Message-ID: <89467.c640612183@nixpkgs.nixlore.dev>
In-Reply-To: <89467@nixpkgs.nixlore.dev>
References: <89467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89467#issuecomment-640612183
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen: Thanks a lot, I missed this problem.

I cannot start the tutorial in the demo. I think the problem is, that files from factorio get copied into the user home and then cannot be changed anymore. The current non-experimental (0.17.79) factorio-demo has the same problem.

I now remember, I also saw this before in the non-demo factorio version. I hacked around it with a "while true; chmod ug+w .factorio; done" or something like that.

Might be related to #39807.

I guess I just drop that commit and don't add a (broken) factorio-demo-experimental for now.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailman: refactor package structure
Date: Tue, 17 May 2022 15:48:46 +0000
Message-ID: <170797.c1129034983@nixpkgs.nixlore.dev>
In-Reply-To: <170797@nixpkgs.nixlore.dev>
References: <170797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170797#issuecomment-1129034983
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get this into 22.05?

Strongly in favor.

> A change I've always meant to make was separating pythonEnv into ones for Mailman and malman-web for that reason. What do you think?

Shouldn't be too hard I guess.... We should still use a custom package set because of some shared things (such as hyperkitty + the psycopg2 fix), but we could add `buildMailmanEnv` and `buildMailmanWebEnv` instead.

Since some conflicts need to be resolved anyways, I can take care of that during the next few days.

From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking: Set networking.search to [domain] by default
Date: Mon, 10 Aug 2020 04:35:51 +0000
Message-ID: <94986.c671157954@nixpkgs.nixlore.dev>
In-Reply-To: <94986@nixpkgs.nixlore.dev>
References: <94986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94986#issuecomment-671157954
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `domain` and `search` are mutually exclusive, so I should just remove `domain` at all. And also there is a suspicion that just adding a `search` line with an empty list is not enough to disable this behaviour, I’ll need to take a close look :/.

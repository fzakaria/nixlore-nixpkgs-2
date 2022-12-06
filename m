From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Tue, 06 Dec 2022 14:53:25 +0000
Message-ID: <201859.c1339504077@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1339504077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Cassandra, only the `cqlsh` command seems affected. This is fixed in Cassandra >=4, which is in master now, but for now users are still on 3 and need to do a major migration. I don't know the impact of this migration.

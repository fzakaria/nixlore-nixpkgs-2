From: "rail" <rail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 20 Jan 2022 15:10:18 +0000
Message-ID: <152626.c1017606068@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1017606068
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress last night, but still not there.

This is my [current patch](https://gist.github.com/rail/6c7124279e523f6082b0344fb2ff5527) against the last commit in this PR. 

It builds until yarn tries to download some files that are missing in the `pkg/ui/yarn-vendor` directory. Probably there may be a workaround, but better to solve the issue upstream.

Also found this one: https://github.com/cockroachdb/cockroach/issues/75137

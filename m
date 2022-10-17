From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymc: mark knownVulnerabilities OVE-20221017-0001
Date: Mon, 17 Oct 2022 22:03:51 +0000
Message-ID: <196476.c1281551392@nixpkgs.nixlore.dev>
In-Reply-To: <196476@nixpkgs.nixlore.dev>
References: <196476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196476#issuecomment-1281551392
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note about "needless delays in merging", this wouldn't be published on channels until it anyways evals through hydra, and channels update. So the few minutes "wasted" here are a fraction of the total time it'll take to propagate fully. It's too ensure the eval isn't accidentally broken in these situations.

Also end-users need to update channels after they get a bump.

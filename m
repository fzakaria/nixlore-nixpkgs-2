From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: Enable cloud support using ACLK-NG
Date: Fri, 21 May 2021 17:04:09 +0000
Message-ID: <123709.c846107376@nixpkgs.nixlore.dev>
In-Reply-To: <123709@nixpkgs.nixlore.dev>
References: <123709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123709#issuecomment-846107376
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just learned that ACLK-NG, the mechanism we would like to use to enable cloud support is currently broken on MacOS/Darwin (See netdata/netdata#10842). I will edit this PR to conditionally disable the agent-cloud link if we are on Darwin.

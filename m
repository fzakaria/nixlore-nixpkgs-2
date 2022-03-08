From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: require big-parallel on large, slow builds
Date: Tue, 08 Mar 2022 12:23:26 +0000
Message-ID: <120679.c1061722434@nixpkgs.nixlore.dev>
In-Reply-To: <120679@nixpkgs.nixlore.dev>
References: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679#issuecomment-1061722434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we revert this change for aws-sdk-cpp? I just build aws-sdk-cpp on a 4-core machine with 32GB RAM which was already under 50% load in 2 minutes. I don't think that justifies as big-parallel when chrome takes 30+ minutes on a 64 core machine with 64GB.

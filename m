From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Mon, 31 Jan 2022 21:01:18 +0000
Message-ID: <154120.c1026204799@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1026204799
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are only 'skip'ped commits left to test.
The first bad commit could be any of:
https://github.com/tpoechtrager/cctools-port/commit/9370fb2beedf80e2a399ed2210ca7dcf7ed77351
https://github.com/tpoechtrager/cctools-port/commit/05dea216c9519492f3d3e4bb8700b7fea812306b
https://github.com/tpoechtrager/cctools-port/commit/1bcd6f8a768588046b9f7c9b6746abfc98a952e6
https://github.com/tpoechtrager/cctools-port/commit/b7f4bf37ce02098e6960e29d13999d046bdf57c5
We cannot bisect more!

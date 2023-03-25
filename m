From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sat, 25 Mar 2023 10:44:28 +0000
Message-ID: <221851.c1483791829@nixpkgs.nixlore.dev>
In-Reply-To: <221851@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#issuecomment-1483791829
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 thanks again, excellent find, fixed that (and updated the tests to make sure we don't regress to the previous case).
@SuperSandro2000 I applied one of your suggestions as it might save us a few rebuilds (I guess we can re-target against `master` then, right @RaitoBezarius ?), thanks! Left a comment regarding the other.

also, pinging @marsam while this doesn't change the default behavior and Darwin is fixed now (and the runtime-closure's footprint is lower), it would be cool to get some feedback from you as you had some remarks re the previous attempts :)

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Tue, 30 Aug 2022 07:24:39 +0000
Message-ID: <188492.c1231254968@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1231254968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (but it looks pretty bad for now)

I mean where's the fun if everything would've built fine already :upside_down_face: 

But to be serious: I didn't expect it to fail that early, but the problem appears to be GCC: https://hydra.nixos.org/build/189053872/nixlog/1/tail
I'll take a look soonish. But I mean given that it breaks so much so early, creating a jobset for this change was appropriate %)

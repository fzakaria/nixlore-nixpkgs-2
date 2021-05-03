From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix meta.position
Date: Mon, 03 May 2021 09:50:48 +0000
Message-ID: <112504.c831151869@nixpkgs.nixlore.dev>
In-Reply-To: <112504@nixpkgs.nixlore.dev>
References: <112504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112504#issuecomment-831151869
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4 failing tests from hydra

This PR doesn't touch the actual derivations, so it's not the cause. (for completeness sake; I know you know)

> But I like the improvement in ergonomics :)

I'm going to take that as an approval. This PR is quite trivial and has been sitting around for too long. I do think changes like this should be seen by multiple people, but I think it's time.

Thanks for having a look :)

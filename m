From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Sun, 15 Nov 2020 22:20:06 +0000
Message-ID: <103783.c727646895@nixpkgs.nixlore.dev>
In-Reply-To: <103783@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#issuecomment-727646895
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Maybe enable aarch64, like I pushed for julia_15 before squashing?
>
>Did @Lucus16 or anyone else tested the expression on aarch64? I didn't even do it for x86_64 :sweat_smile: . 

I did check that both x86_64 and aarch64 passed on ofborg at least; isn't a part of the point of the cleanup to reenable a sufficient amount of tests for this to be enough?

Maybe before backporting it is a good idea to wait for Hydra to build all the supported architectures and test them…

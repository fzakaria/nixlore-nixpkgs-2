From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Fri, 02 Dec 2022 01:54:47 +0000
Message-ID: <203997.r1201883036@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#pullrequestreview-1201883036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. Some early feedback from me.
Where can I find the code you used to generate this?

Can we please fix an earlier error and move broken to the end of meta?

Also for longer lines I would like to move the commend above.

If both x86 and aarch64 of darwin are marked broken then we can also just admit it and simplify the code to just mark it broken for darwin.

If no or is used then we can ommit the ().

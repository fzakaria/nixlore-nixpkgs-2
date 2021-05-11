From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.arrow: 1.0.3 -> 1.1.0
Date: Tue, 11 May 2021 16:20:32 +0000
Message-ID: <121481.c838776213@nixpkgs.nixlore.dev>
In-Reply-To: <121481@nixpkgs.nixlore.dev>
References: <121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121481#issuecomment-838776213
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't ship `python3Packages.arrow_1` in 21.05.

Agreed



> Should we let this go to staging despite breaking changes being disallowed or should we just take the part that removes `arrow_1` without the update?

I think we should merge the removal of the pinned package. The breaking change should be post-poned til after branch-off

From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: post python-unstable/staging-next merge fixes
Date: Thu, 07 Apr 2022 19:00:17 +0000
Message-ID: <167679.c1092096871@nixpkgs.nixlore.dev>
In-Reply-To: <167679@nixpkgs.nixlore.dev>
References: <167679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167679#issuecomment-1092096871
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I really appreciate the idea and I will add Sage to a few dependencies' `passthru.tests` in the near future. However, for the particular case of networkx, I have to agree with @FRidh's feedback, and because of this I have removed the [commit](https://github.com/NixOS/nixpkgs/commit/1b0fd2d1a1286985a2a8d4b7bd17bec026db19a0) you pushed (Sage is currently broken on master and this PR fixes it, so I want it to be as minimal as possible). Sorry for the trouble and thanks again for the suggestion!

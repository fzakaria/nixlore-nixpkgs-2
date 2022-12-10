From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npmHooks.npmCheckHook: init
Date: Sat, 10 Dec 2022 23:19:37 +0000
Message-ID: <205234.c1345406641@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234#issuecomment-1345406641
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the only thing I'm unsure about is if these fixes should be squashed into the commit that introduces the hook, since without them, the builds will fail. (e.g. should I care more about granular commits, or introducing new failures that are then immediately fixed?)

Would appreciate thoughts on this.

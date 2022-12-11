From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npmHooks.npmCheckHook: init
Date: Sun, 11 Dec 2022 21:00:25 +0000
Message-ID: <205234.c1345655045@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234#issuecomment-1345655045
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the only thing I'm unsure about is if these fixes should be squashed into the commit that introduces the hook, since without them, the builds will fail. (e.g. should I care more about granular commits, or introducing new failures that are then immediately fixed?)

Can you order the test fix commits before the new hook commit to avoid intermediate breakage?

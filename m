From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.15.0 -> 2.16.0
Date: Sun, 20 Nov 2022 23:37:51 +0000
Message-ID: <198990.c1321277406@nixpkgs.nixlore.dev>
In-Reply-To: <198990@nixpkgs.nixlore.dev>
References: <198990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198990#issuecomment-1321277406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me try to fix that.

> (Note that when this got merged, no breaking changes were allowed in `staging` for a few days already. Though I expect the transition didn't get much publicity.)

Even if it got merged outside of that it would be a problem because intel-media-driver is required for hardware acceleration on newer Intel iGPUs.

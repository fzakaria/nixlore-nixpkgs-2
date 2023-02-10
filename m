From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: Fix path to layer binary in layer description
Date: Fri, 10 Feb 2023 22:06:04 +0000
Message-ID: <215612.r1294122495@nixpkgs.nixlore.dev>
In-Reply-To: <215612@nixpkgs.nixlore.dev>
References: <215612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215612#pullrequestreview-1294122495
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh nice catch! I show up in the blame, but I didn't originally add this (just moved it out of `patchPhase` into `postPatch`). I like this new approach though, definitely seems more reliable!

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>

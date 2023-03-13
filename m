From: "imjasonh" <imjasonh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.12.0 -> 0.13.0
Date: Mon, 13 Mar 2023 16:06:30 +0000
Message-ID: <220754.c1466438778@nixpkgs.nixlore.dev>
In-Reply-To: <220754@nixpkgs.nixlore.dev>
References: <220754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220754#issuecomment-1466438778
X-GitHub-Login: imjasonh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it seems that @imjason already made this upgrade on Wolfi OS project, so, we may consider that it is safe to continue to do this upgrade 🤔
> 
> > _[wolfi-dev/os#734 (comment)](https://github.com/wolfi-dev/os/pull/734#event-8721559687)_

FWIW I think it's fine to package ko v0.13.0 in wolfi and nixpkgs even if we decide to cut v0.13.1 to fix the image signing issue. The ko source and binary are both good to go, it's only the image artifact that should be materially different, and neither wolfi nor nixpkgs care about that.

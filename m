From: "Intuinewin" <Intuinewin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-linter: 0.6.0 -> 0.6.1
Date: Sat, 01 Apr 2023 18:08:07 +0000
Message-ID: <224235.c1493063816@nixpkgs.nixlore.dev>
In-Reply-To: <224235@nixpkgs.nixlore.dev>
References: <224235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224235#issuecomment-1493063816
X-GitHub-Login: Intuinewin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> changelog   = "https://github.com/stackrox/kube-linter/releases/tag/${version}";
> ```
> 
> I guess this needs to be `v${version}` now? Curious that the tag naming scheme was changed.

Indeed, I'll change that. For the reason for this change, you can check this issue: https://github.com/stackrox/kube-linter/issues/494

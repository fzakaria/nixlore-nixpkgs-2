From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.2 -> 14.2.1
Date: Fri, 03 Sep 2021 08:53:43 +0000
Message-ID: <135811.c912375498@nixpkgs.nixlore.dev>
In-Reply-To: <135811@nixpkgs.nixlore.dev>
References: <135811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135811#issuecomment-912375498
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git2go binary problem is most likely caused by this upstream change:
https://gitlab.com/gitlab-org/gitaly/-/commit/e7f8fe4f6759669c24b2fd216beaab4a477c5b3d

I'll try your workaround and if that turns out to be the only issue we can find a proper fix for it without reverting to 14.1.x.

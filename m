From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Thu, 23 Mar 2023 16:03:21 +0000
Message-ID: <217205.c1481462367@nixpkgs.nixlore.dev>
In-Reply-To: <217205@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#issuecomment-1481462367
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will probably break the existing zsh configurations of some people, right?

For users who set their shell to zsh and do not enable the system-level zsh module, yes, there are changed behaviours listed in the [proposal 2](https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1133059911).  I have added a release note for that.  That should be enough, right?

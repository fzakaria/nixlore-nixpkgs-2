From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.2 -> 14.2.1
Date: Thu, 26 Aug 2021 17:49:51 +0000
Message-ID: <135811.c906616433@nixpkgs.nixlore.dev>
In-Reply-To: <135811@nixpkgs.nixlore.dev>
References: <135811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135811#issuecomment-906616433
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, pages don't work. Seems to be because of [breaking changes introduced in v14](https://gitlab.com/gitlab-org/gitlab/-/issues/331699). The module would have to be adapted to support it, afaict. However, this doesn't make the test fail, even though the `gitlab-pages` service clearly fails to start, so there's some weirdness there, too.

cc @ajs124 @dasJ

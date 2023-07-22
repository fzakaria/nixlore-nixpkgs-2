From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 18:02:42 +0000
Message-ID: <244866.c1646640597@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646640597
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> helpers like isGitea/isForgejo and make things conditional based on that.

Keep in mind that since forgejo is meant to be a "friendly fork" which is upstreaming, there should never be a need for such distinctions, outside of that awkward period when forgejo is still preparing the final release.

EDIT So so that option would effectively turn out to: Support multiple gitea versions on a module level. Let me add that to the list ...

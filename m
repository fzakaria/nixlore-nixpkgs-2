From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: highest rebuild count should NEVER be grayed out
Date: Thu, 30 Nov 2023 11:10:14 +0000
Message-ID: <253500.c1833549766@nixpkgs.nixlore.dev>
In-Reply-To: <253500@nixpkgs.nixlore.dev>
References: <253500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253500#issuecomment-1833549766
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes it too easy to give admin to a user on the repo, and then they can do whatever they want. It also extends the attack surface in case a third-party app gets hacked.

A better approach would be to have a separate repo with the configuration. See https://github.com/NixOS/nixos-org-configurations/issues/310

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/activation-script: make scripts well-typed
Date: Mon, 22 Feb 2021 07:46:11 +0000
Message-ID: <113952.c783164787@nixpkgs.nixlore.dev>
In-Reply-To: <113952@nixpkgs.nixlore.dev>
References: <113952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113952#issuecomment-783164787
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should completely safe for this reason: the change of the type to a `submodule` means the merging strategy has changed; but since the type was `unspecified` there was no strategy no being with. In fact no module in NixOS has ever touched `system.activationScripts`, besides defining new scripts.

Anyway, I don't want to spearhead this change. I'll leave the PR open for discussion.

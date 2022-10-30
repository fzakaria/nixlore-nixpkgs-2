From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Sun, 30 Oct 2022 19:31:46 +0000
Message-ID: <198113.c1296333860@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1296333860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it also breaks the tests. Sigh.

> How about throwing a warning if default credentials are used? I think throwing an error is way too strict, but a warning should be fine, if not a little annoying.

No, throwing an error if insecure and publicly known default credentials for an administration accounts are used is alright.

> I'd rather not diverge with the upstream unless necessary.

We often diverge from upstream if there are good reasons like security and secure by default.

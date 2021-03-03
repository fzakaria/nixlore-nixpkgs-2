From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Wed, 03 Mar 2021 17:55:24 +0000
Message-ID: <114290.c789935680@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-789935680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer if we didn't add the plugins attrset to the pkgs top-level, and instead kept it in `beets.passthru.plugins`.

We need to eval them and build them or we don't notice any regressions. Right now they are not building.

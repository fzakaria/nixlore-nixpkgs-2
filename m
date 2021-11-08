From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 10:51:38 +0000
Message-ID: <145004.rc744608589@nixpkgs.nixlore.dev>
In-Reply-To: <145004.patch.71293a3daa25@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev> <145004.patch.71293a3daa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#discussion_r744608589
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
> @@ -1,57 +0,0 @@
> -{
> -  "repository": {},
> -  "license": "MIT",

In the last version of plausible, the package.json is missing version number, it was causing problems with yarn.
I've landed a PR upstream, but unfortunately just after the release. We might still need package.json until the next release (1.5.0 which won't be before another 6 months).

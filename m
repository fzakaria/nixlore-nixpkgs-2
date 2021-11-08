From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 11:18:00 +0000
Message-ID: <145004.rc744628089@nixpkgs.nixlore.dev>
In-Reply-To: <145004.rc744608589@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev> <145004.rc744608589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#discussion_r744628089
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
> @@ -1,57 +0,0 @@
> -{
> -  "repository": {},
> -  "license": "MIT",

I'm glad we are getting rid of that really hard to debug error.

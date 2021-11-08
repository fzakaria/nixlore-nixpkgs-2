From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] replace mkYarnModules with yarnSetupHook
Date: Mon, 08 Nov 2021 10:52:47 +0000
Message-ID: <145004.rc744609481@nixpkgs.nixlore.dev>
In-Reply-To: <145004.rc744608589@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev> <145004.rc744608589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004#discussion_r744609481
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
> @@ -1,57 +0,0 @@
> -{
> -  "repository": {},
> -  "license": "MIT",

mkYarnModules requires a version number in package.json, but yarnSetupHook does not

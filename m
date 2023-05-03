From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 09:17:33 +0000
Message-ID: <229512.c1532699967@nixpkgs.nixlore.dev>
In-Reply-To: <229512@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#issuecomment-1532699967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That also makes me realise there's still `@antora/site-generator-default` in `node-packages.json`, but it gets built here. `@antora/site-generator-default` itself does not provide any binaries, so it might be worth deleting it from `node-packages.json` as well?

Good catch, does not sound useful to me.

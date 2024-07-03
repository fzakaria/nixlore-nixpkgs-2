From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: miniflare
Date: Wed, 03 Jul 2024 16:56:35 +0000
Message-ID: <176235.c2206796162@nixpkgs.nixlore.dev>
In-Reply-To: <176235@nixpkgs.nixlore.dev>
References: <176235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176235#issuecomment-2206796162
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am guessing that someone will have to package some or all of the individual projects in the `workers-sdk` pnpm monorepo and then ideally try and reuse packages. `wrangler` will likely want a `workerd` package from https://github.com/cloudflare/workerd and then if `miniflare` is packaged we'd want to try and reuse that instead of embedding another copy in `wrangler`. there are a variety of packages all nested in that repo. it'd be nice if we could generate a package for each target of the repo from the repo root, but i have no idea how to do that.

From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `verdaccio` npm registry
Date: Tue, 29 Apr 2025 15:37:07 +0000
Message-ID: <232762.c2839373679@nixpkgs.nixlore.dev>
In-Reply-To: <232762@nixpkgs.nixlore.dev>
References: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762#issuecomment-2839373679
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but yarn, and more specifically it uses pnp for module resolution
> 
> If that's a blocker, might have a fix switching to yarn node_linker instead pnp. Would that help?

Thanks for reaching out!

I already tried by forking the branch 6.x and using `nodeLinker: node-modules` in `.yarnrc.yml` and it does the trick as I don't have to put up any workaround to make it work.

If you want I can open a PR for Verdaccio and force it to use `node-modules`

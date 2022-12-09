From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 09 Dec 2022 18:26:35 +0000
Message-ID: <204023.c1344625459@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1344625459
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it broke msmtp (I'm on `aarch64-darwin`):
> 
> ```
> $ nix-env --install --attr nixpkgs.msmtp --dry-run
> (dry run; not doing anything)
> installing 'msmtp-1.8.22'
> error: pyyaml-6.0 not supported for interpreter python2.7
> (use '--show-trace' to show detailed location information)
> ```

Not related to this PR.

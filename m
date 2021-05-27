From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 18:00:56 +0000
Message-ID: <122728.rc640849815@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640849815
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +
> +The `hyda-report.hs ping-maintainers` command generates a Markdown document
> +that you can paste in a GitHub comment on the PR opened above.  This
> +comment describes which Haskell packages are now failing to build.  It also
> +pings the maintainers so that they know to fix up their packages.
> +
> +It may be helpful to pipe `hydra-report.hs ping-maintainers` into `xclip`
> +(XOrg) or `wl-clip` (Wayland) in order to post on GitHub.

```suggestion
(XOrg) or `wl-copy` (Wayland) in order to post on GitHub.
```

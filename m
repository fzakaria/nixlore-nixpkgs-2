From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions needed for in Nixpkgs
Date: Fri, 15 Jan 2021 08:58:03 +0000
Message-ID: <104594.c760763554@nixpkgs.nixlore.dev>
In-Reply-To: <104594@nixpkgs.nixlore.dev>
References: <104594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104594#issuecomment-760763554
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb wrote—
> I'm not actually sure it's that easy to drop permissions. You can overwrite the GITHUB_TOKEN environment variable, [...]

Is there a `GITHUB_TOKEN` environment variable? ["GitHub Actions / Reference / Environment variables"](https://docs.github.com/en/free-pro-team@latest/actions/reference/environment-variables) doesn't seem to mention one; `GITHUB_TOKEN` seems to be a property of the `secrets` [context](https://docs.github.com/en/free-pro-team@latest/actions/reference/context-and-expression-syntax-for-github-actions#contexts).

> [...] but it's still available as github.token context.

Available to a running action, if the author of the workflow (YAML file) doesn't provide it? I don't see that in the documentation, though it's very possible that I missed it.

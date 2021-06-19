From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Sat, 19 Jun 2021 00:59:24 +0000
Message-ID: <127427.rc654727029@nixpkgs.nixlore.dev>
In-Reply-To: <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r654727029
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1602,3 +1602,29 @@ The following rules are desired to be respected:
> [...]
> +### Updating packages in bulk
> +
> +There is a tool to update alot of python libraries in bulk, it exists at
> +`./maintainers/scripts/update-python-libraries` with this repository.
> +
> +It can quickly update minor or major versions for all packages selected
> +and create update commits, and supports the `fetchPypi`, `fetchUrl` and
> +`fetchFromGitHub` fetchers.

```suggestion
`fetchFromGitHub` fetchers. When updating lots of packages that are hosted on GitHub, exporting a `GITHUB_API_TOKEN` is recommended.
```

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/go: convert to markdown
Date: Thu, 26 Nov 2020 13:00:33 +0000
Message-ID: <105025.rc531013243@nixpkgs.nixlore.dev>
In-Reply-To: <105025.patch.80b395015b78@nixpkgs.nixlore.dev>
References: <105025@nixpkgs.nixlore.dev> <105025.patch.80b395015b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105025#discussion_r531013243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -0,0 +1,156 @@
> [...]
> +arguments are of special significance to the function:
> +
> +- `vendorSha256`: is the hash of the output of the intermediate fetcher
> +   derivation. `vendorSha256` can also take `null` as an input. When `null` is
> +   used as a value, rather than fetching the dependencies and vendoring them, we
> +   use the vendoring included within the source repo. If you'd like to not have
> +   to update this field on dependency changes, run `go mod vendor` in your
> +   source repo and set `vendorSha256 = null;`

It would be nice not to hard-wrap the lines. All modern editors (even stuff like nano) have soft-wrapping but tools like `git diff` cannot handle hard-wrapping.

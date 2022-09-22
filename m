From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python docs: document attribute to use for non-PyPI projects
Date: Thu, 22 Sep 2022 11:30:21 +0000
Message-ID: <192425.rc977540996@nixpkgs.nixlore.dev>
In-Reply-To: <192425.patch.9e02095f4ebf@nixpkgs.nixlore.dev>
References: <192425@nixpkgs.nixlore.dev> <192425.patch.9e02095f4ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192425#discussion_r977540996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1780,6 +1780,9 @@ The following rules are desired to be respected:
>    that characters should be converted to lowercase and `.` and `_` should be
>    replaced by a single `-` (foo-bar-baz instead of Foo__Bar.baz).
>    If necessary, `pname` has to be given a different value within `fetchPypi`.
> +* Packages from sources such as GitHub and GitLab that do not exist on PyPI
> +  should not use a name that is already used on PyPI. When possible, they should
> +  use the package repository name prefixed with the owner (e.g. organization) name.

Possibly good idea to add an example like `organization-project` to specify the delimiter unless that is clear from the previous bullet point.

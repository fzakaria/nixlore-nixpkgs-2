From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:04:51 +0000
Message-ID: <176557.rc932715617@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.84b5e9615665@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.84b5e9615665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932715617
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -652,7 +652,35 @@ stdenv.mkDerivation {
> [...]
> +
> +  ...
> +}
> +```
> +
> +However, we're not guaranteed that `nixosTests.nginx` uses our package definition.
> +Furthermore, some `nixosTests` have a test matrix that tests multiple versions.
> +Let's look at `cassandra` for a more complete example:

```suggestion
Furthermore, some `nixosTests` have a test matrix that tests multiple versions.

Let's look at `cassandra` for a more complete example:
```

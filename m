From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release notes: Mention consul breaking changes
Date: Fri, 25 Jun 2021 00:29:16 +0000
Message-ID: <128059.rc658371648@nixpkgs.nixlore.dev>
In-Reply-To: <128059.patch.3e7ef7547ab7@nixpkgs.nixlore.dev>
References: <128059@nixpkgs.nixlore.dev> <128059.patch.3e7ef7547ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128059#discussion_r658371648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -26,6 +26,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Those making use of `buildBazelPackage` will need to regenerate the fetch hashes (preferred), or set `fetchConfigured = false;`.
>  
> +- `consul` was upgraded to a new major release with breaking changes, see upstream changelog.

```suggestion
- `consul` was upgraded to a new major release with breaking changes, see [upstream changelog](https://github.com/hashicorp/consul/releases/tag/v1.10.0).
```

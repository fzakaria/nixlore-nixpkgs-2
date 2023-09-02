From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Sat, 02 Sep 2023 08:00:10 +0000
Message-ID: <248013.rc1313774767@nixpkgs.nixlore.dev>
In-Reply-To: <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev> <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#discussion_r1313774767
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -37,6 +37,9 @@ Below is a short excerpt of some points in there:
> 
>      The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
> 
> +  When adding yourself as maintainer, in the same pull request make a separate commit with the message `maintainers: add <handle>`.

```suggestion
  When adding yourself as maintainer, in the same pull request make a separate commit with the message `maintainers: add <handle>`.
Add the commit before those making changes to the package or module.
```

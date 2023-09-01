From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Fri, 01 Sep 2023 16:42:47 +0000
Message-ID: <248013.rc1313271720@nixpkgs.nixlore.dev>
In-Reply-To: <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev> <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#discussion_r1313271720
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -37,6 +37,8 @@ Below is a short excerpt of some points in there:
> 
>      The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
> 
> +  In case of adding yourself as maintainer, do it in a separated commit (no need for a Pull Request), with message `maintainers: add <handle>`. See also ([the section of manual about meta.maintainers](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers).

```suggestion
  When adding yourself as maintainer, in the same pull request make a separate commit with the message `maintainers: add <handle>`.
  See [Nixpkgs Maintainers](../maintainers/README.md) for details.
```
Given the information will be expanded in https://github.com/NixOS/nixpkgs/pull/250344, we should rather link to that file. We can still add information on NixOS contributions later.

@NixOS/documentation-team let's make sure this gets merged quickly.

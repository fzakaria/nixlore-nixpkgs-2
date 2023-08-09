From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add myself as a code owner of the contributing documentation
Date: Wed, 09 Aug 2023 18:27:30 +0000
Message-ID: <248166.rc1289024357@nixpkgs.nixlore.dev>
In-Reply-To: <248166.rc1289016154@nixpkgs.nixlore.dev>
References: <248166@nixpkgs.nixlore.dev> <248166.rc1289016154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248166#discussion_r1289024357
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -58,9 +58,11 @@
> [...]
>  /maintainers/scripts/doc @jtojnar @ryantm
>  
> -/doc/build-aux/pandoc-filters @jtojnar
> -/doc/contributing/ @fricklerhandwerk
> -/doc/contributing/contributing-to-documentation.chapter.md @jtojnar @fricklerhandwerk
> +# Contributor documentation
> +/CONTRIBUTING.md @infinisil
> +/.github/PULL_REQUEST_TEMPLATE.md

Because it actually is valid: A line with no owner is used to exclude a path from ownership. 
```
# In this example, @octocat owns any file in the `/apps`
# directory in the root of your repository except for the `/apps/github`
# subdirectory, as its owners are left empty.
/apps/ @octocat
/apps/github
```
- [Codeowners docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#example-of-a-codeowners-file)

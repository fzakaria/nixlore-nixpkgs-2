From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:07:19 +0000
Message-ID: <177272.rc979064913@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979064913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -10,6 +10,8 @@ Nix comes with certain defaults about what packages can and cannot be installed,
>  
>  -   The package has known security vulnerabilities but has not or can not be updated for some reason, and a list of issues has been entered in to the package's `meta.knownVulnerabilities`.
>  
> +-   There are warnings for package which must be acknowledged, e.g. deprecation notices.

```suggestion
-   There are warnings for packages which must be acknowledged, e.g. deprecation notices.
```

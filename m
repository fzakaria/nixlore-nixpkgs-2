From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 05:00:33 +0000
Message-ID: <91464.rc445968068@nixpkgs.nixlore.dev>
In-Reply-To: <91464.patch.3fe32b4b4ff9@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.patch.3fe32b4b4ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r445968068
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2090,6 +2090,11 @@
>      githubId = 10198051;
>      name = "Drew Risinger";
>    };
> +  drfacepalm = {
> +    email = "lucaslin111@gmail.com";
> +    github = "DrFacepalm";

```suggestion
    github = "DrFacepalm";
    githubId = 31267481;
```

```
lib.maintainers.drfacepalm: If `github` is specified, `githubId` must be too.
The GitHub ID for GitHub user DrFacepalm is 31267481:
    githubId = 31267481;
```

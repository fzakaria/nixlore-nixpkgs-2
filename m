From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add warning to actions with writeable GITHUB_TOKEN
Date: Sat, 19 Mar 2022 19:34:30 +0000
Message-ID: <164880.rc830519437@nixpkgs.nixlore.dev>
In-Reply-To: <164880.patch.92a720cbacbd@nixpkgs.nixlore.dev>
References: <164880@nixpkgs.nixlore.dev> <164880.patch.92a720cbacbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164880#discussion_r830519437
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -2,6 +2,12 @@ name: Backport
>  on:
>    pull_request_target:
>      types: [closed, labeled]
> +
> +# WARNING:
> +# When extending this action, be aware that $GITHUB_TOKEN allows write access to
> +# the github repository. This means that is should not evaluate user input in a

```suggestion
# the GitHub repository. This means that it should not evaluate user input in a
```

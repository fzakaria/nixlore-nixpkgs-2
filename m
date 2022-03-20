From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add warning to actions with writeable GITHUB_TOKEN
Date: Sun, 20 Mar 2022 22:06:13 +0000
Message-ID: <164880.rc830679918@nixpkgs.nixlore.dev>
In-Reply-To: <164880.patch.92a720cbacbd@nixpkgs.nixlore.dev>
References: <164880@nixpkgs.nixlore.dev> <164880.patch.92a720cbacbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164880#discussion_r830679918
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pending-set.yml b/.github/workflows/pending-set.yml
> @@ -3,6 +3,11 @@ name: "set pending status"
>  on:
>    pull_request_target:
>  
> +# WARNING:
> +# When extending this action, be aware that $GITHUB_TOKEN allows write access to
> +# the github repository. This means that is should not evaluate user input in a

```suggestion
# the GitHub repository. This means that it should not evaluate user input in a
```

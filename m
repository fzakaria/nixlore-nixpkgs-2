From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/editorconfig: disable until we can combine this with ofborg
Date: Fri, 22 May 2020 13:07:08 +0000
Message-ID: <88608.rc429234786@nixpkgs.nixlore.dev>
In-Reply-To: <88608.patch.8f40299fe2dc@nixpkgs.nixlore.dev>
References: <88608@nixpkgs.nixlore.dev> <88608.patch.8f40299fe2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88608#discussion_r429234786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -1,9 +1,13 @@
>  name: actions
>  
> -on:
> -  pull_request:
> -    branches:
> -      - master
> +# We cannot run this check now, as it gives marks CI as green even though ofborg has not evaluated it yet.

```suggestion
# We cannot run this check now, as it marks CI as green even though ofborg has not evaluated it yet.
```

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 22:17:31 +0000
Message-ID: <248701.rc1294020653@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1294020653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -6,31 +6,104 @@ You can quickly check your edits with the following:
> [...]
> +```
> +
> +Contents of code blocks may be marked up further, e.g. if they refer to arguments that will be substituted into them:
> +
> +```
> +.Bd -literal -offset indent
> +{
> +  options.hostname = "\c

```suggestion
  config.networking.hostname = "\c
```

Make it realistic / correct.

Coincidentally merged an error message improvement today relating to such an error, assuming this would be fed to the module system.

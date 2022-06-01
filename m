From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document pythonRelaxDepsHook
Date: Wed, 01 Jun 2022 17:53:55 +0000
Message-ID: <175288.rc887145678@nixpkgs.nixlore.dev>
In-Reply-To: <175288.patch.2abfe3f700f4@nixpkgs.nixlore.dev>
References: <175288@nixpkgs.nixlore.dev> <175288.patch.2abfe3f700f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175288#discussion_r887145678
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -663,6 +663,70 @@ However, this is done in it's own phase, and not dependent on whether `doCheck =
>  This can also be useful in verifying that the package doesn't assume commonly
>  present packages (e.g. `setuptools`)
>  
> +#### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
> +
> +It is common for upstream to specifies a range of versions for its package
> +dependencies. This makes sense, since it ensures that the package will be build

```suggestion
dependencies. This makes sense, since it ensures that the package will be built
```

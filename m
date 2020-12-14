From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Mon, 14 Dec 2020 10:16:05 +0000
Message-ID: <106845.rc542266425@nixpkgs.nixlore.dev>
In-Reply-To: <106845@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r542266425
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.section.md b/doc/builders/trivial-builders.section.md
> @@ -0,0 +1,48 @@
> [...]
> +  whoami
> +
> +  echo date
> +  date
> +''
> +```
> +
> +- `runCommandCC` {#trivial-builder-runCommandCC}

Attributes can only be added like this to block elements. You would need to use the [bracketed span](https://pandoc.org/MANUAL.html#extension-bracketed_spans) syntax to add ids.

```suggestion
- [`runCommandCC`]{#trivial-builder-runCommandCC}
```

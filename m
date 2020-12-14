From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Mon, 14 Dec 2020 20:50:05 +0000
Message-ID: <106845.rc542768865@nixpkgs.nixlore.dev>
In-Reply-To: <106845.rc542266425@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.rc542266425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r542768865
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

Yes, only use lower level headings – you can only have a single level 1 heading in a section.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix outdated contributing to documentation
Date: Wed, 05 Jul 2023 12:42:46 +0000
Message-ID: <241656.rc1253052418@nixpkgs.nixlore.dev>
In-Reply-To: <241656.patch.731c21db9572@nixpkgs.nixlore.dev>
References: <241656@nixpkgs.nixlore.dev> <241656.patch.731c21db9572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241656#discussion_r1253052418
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -29,6 +18,9 @@ As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation
>  
>  Additional syntax extensions are available, all of which can be used in NixOS option documentation. The following extensions are currently used:
>  
> +- []{#ssec-contributing-markup-tables}
> +  [GFM tables](https://github.github.com/gfm/#tables-extension-).

```suggestion
  Tables, using the [GitHub-flavored Markdown syntax](https://github.github.com/gfm/#tables-extension-).
```

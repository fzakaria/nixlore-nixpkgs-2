From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Wed, 30 Aug 2023 02:49:09 +0000
Message-ID: <252225.rc1309562333@nixpkgs.nixlore.dev>
In-Reply-To: <252225.patch.d613fb52c927@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.patch.d613fb52c927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1309562333
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -82,6 +82,51 @@ Note that because the checksum is computed after applying these effects, using o
> [...]
> +  patches = [ fetchDebianPatch {
> +    inherit pname version;
> +    debianRevision = "5";
> +    name = "Add-quotes-to-SOAPAction-header-in-SoapClient";
> +    hash = "sha256-xA8Wnrpr31H8wy3zHSNfezFNjUJt1HbSXn3qUMzeKc0=";
> +  } ];
> +
> +  // ...

```suggestion
  ...
```

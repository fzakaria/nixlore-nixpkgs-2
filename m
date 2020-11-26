From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/go: convert to markdown
Date: Thu, 26 Nov 2020 12:02:34 +0000
Message-ID: <105025.rc530981942@nixpkgs.nixlore.dev>
In-Reply-To: <105025.patch.80b395015b78@nixpkgs.nixlore.dev>
References: <105025@nixpkgs.nixlore.dev> <105025.patch.80b395015b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105025#discussion_r530981942
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -0,0 +1,156 @@
> +# Go

Anchors should be preserved to avoid breaking links:

```suggestion
# Go {#sec-language-go}
```

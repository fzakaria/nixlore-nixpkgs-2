From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Thu, 24 Dec 2020 10:17:10 +0000
Message-ID: <107444.rc548480810@nixpkgs.nixlore.dev>
In-Reply-To: <107444.patch.f24fd87109da@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.patch.f24fd87109da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r548480810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/README.md b/nixos/doc/manual/from_md/README.md
> @@ -0,0 +1,5 @@
> +This directory is temporarily needed while we transition the manual to CommonMark. It stores the output of the ../md-to-db.sh script that converts CommonMark files back to DocBook.
> +
> +We are choosing to convert the MarkDown to DocBook at authoring time instead of manual building time, because we do not want the pandoc toolchain to become part of the NixOS closure.

```suggestion
We are choosing to convert the Markdown to DocBook at authoring time instead of manual building time, because we do not want the pandoc toolchain to become part of the NixOS closure.
```

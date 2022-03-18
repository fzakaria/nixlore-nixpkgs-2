From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: Update copyright years
Date: Fri, 18 Mar 2022 11:06:36 +0000
Message-ID: <164570.rc829900423@nixpkgs.nixlore.dev>
In-Reply-To: <164570.patch.0ba3874e3a58@nixpkgs.nixlore.dev>
References: <164570@nixpkgs.nixlore.dev> <164570.patch.0ba3874e3a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164570#discussion_r829900423
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-pages.xml b/nixos/doc/manual/man-pages.xml
> @@ -6,7 +6,7 @@
>    <author><personname><firstname>Eelco</firstname><surname>Dolstra</surname></personname>
>     <contrib>Author</contrib>
>    </author>
> -  <copyright><year>2007-2020</year><holder>Eelco Dolstra</holder>
> +  <copyright><year>2007-2022</year><holder>Eelco Dolstra</holder>

```suggestion
  <copyright><year>2007-2022</year><holder>NixOS contributors</holder>
```
This is a community effort where many have contributed. To illustrate:
```
[nixpkgs/nixos/doc/manual]$ for f in man-*; do git blame $f; done | grep Eelco | wc -l
593

[nixpkgs/nixos/doc/manual]$ for f in man-*; do git blame $f; done | wc -l
1875

```
While these stats may be biased, no copyright was reassigned, to my knowledge, and we can't trivialize all contributions by others.

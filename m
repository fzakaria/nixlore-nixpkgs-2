From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert Emacs documentation from XML DocBook to Commonmark
Date: Sun, 29 Nov 2020 06:08:47 +0000
Message-ID: <105300.rc532161415@nixpkgs.nixlore.dev>
In-Reply-To: <105300.patch.19973c189383@nixpkgs.nixlore.dev>
References: <105300@nixpkgs.nixlore.dev> <105300.patch.19973c189383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105300#discussion_r532161415
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/index.xml b/doc/builders/packages/index.xml
> @@ -9,7 +9,7 @@
>   <xi:include href="dlib.xml" />
>   <xi:include href="eclipse.xml" />
>   <xi:include href="elm.xml" />
> - <xi:include href="emacs.xml" />
> + <xi:include href="emacs.section..xml" />

```suggestion
 <xi:include href="emacs.section.xml" />
```

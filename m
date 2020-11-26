From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Thu, 26 Nov 2020 11:10:25 +0000
Message-ID: <105004.rc530952769@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530919148@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530919148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r530952769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,113 @@
> +
> +Qt
> +=
> +This section describes the differences between Nix expressions for Qt libraries and applications and Nix expressions for other C++ software. Some knowledge of the latter is assumed.
> +
> +There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
> +
> +**Nix expression for a Qt package (default.nix)**

It is a [pandoc’s markdown extension](https://pandoc.org/MANUAL.html#pandocs-markdown) but I think it makes sense to preserve as much of semantics as possible until actual markdown implementation is selected.

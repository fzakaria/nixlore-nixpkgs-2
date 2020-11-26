From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Thu, 26 Nov 2020 11:00:31 +0000
Message-ID: <105004.rc530946911@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530919148@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530919148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r530946911
X-GitHub-Login: wiltaylor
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

Awesome thanks. I was wondering how to get anchors in common markdown, couldn't see it in the spec :).

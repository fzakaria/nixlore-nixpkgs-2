From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Thu, 26 Nov 2020 11:02:19 +0000
Message-ID: <105004.rc530947990@nixpkgs.nixlore.dev>
In-Reply-To: <105004.patch.6dc33f863421@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.patch.6dc33f863421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r530947990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,114 @@
> [...]
> +mkDerivation {
> +  # ...
> +
> +  # Disable this library with Qt &lt; 5.9.0
> +  meta.broken = builtins.compareVersions qtbase.version "5.9.0" &lt; 0;
> +}
> +```
> +**Adding a library to Nixpkgs**

The id should be added to other headings as well.

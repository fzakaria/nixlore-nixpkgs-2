From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 05:25:08 +0000
Message-ID: <161098.rc876605176@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873611814@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873611814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876605176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -215,3 +215,31 @@ Unfree package that cannot be redistributed. You can build it yourself, but you
> [...]
> +
> +### `lib.sourceTypes.fromSource` {#lib.sourceTypes.fromSource}
> +
> +Package elements which are produced by a nixpkgs derivation which builds them from source code.
> +
> +### `lib.sourceTypes.binaryNativeCode` {#lib.sourceTypes.binaryNativeCode}
> +
> +Native code to be executed on the target system's CPU, built by a third party. This includes packages which wrap a downloaded AppImage or Flatpak.

> Agreed

@risicle, you can incorporate the suggestion into your PR by clicking the "commit suggestion" (or something like that) button in the github UI.

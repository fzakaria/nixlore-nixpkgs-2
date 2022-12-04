From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Sun, 04 Dec 2022 00:13:55 +0000
Message-ID: <172237.rc1038887793@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc882126443@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc882126443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1038887793
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/configuration/bootloader-external.section.xml b/nixos/doc/manual/from_md/configuration/bootloader-external.section.xml
> @@ -0,0 +1,41 @@
> +<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-bootloader-external">

You're right, it's a dupe of https://github.com/NixOS/nixpkgs/pull/172237/files#diff-8639dc73210a20178e2d73b591a7c77402873cf0b32f58eed88d08493c7edea3, which should be automatically populated thanks to `meta.doc`. Fixed.

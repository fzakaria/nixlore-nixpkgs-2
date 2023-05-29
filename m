From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 29 May 2023 11:00:26 +0000
Message-ID: <167249.rc1209197360@nixpkgs.nixlore.dev>
In-Reply-To: <167249.r1449302470@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.r1449302470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1209197360
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -139,6 +139,14 @@
>            <link xlink:href="options.html#opt-services.hadoop.hbase.enable">services.hadoop.hbase</link>.
>          </para>
>        </listitem>
> +      <listitem>

I don't think you need to add both the markdown and the xml version of this documentation. Remove this, and add only a markdown line in the latest `rl-2311.section.md` file.

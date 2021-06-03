From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Thu, 03 Jun 2021 16:09:16 +0000
Message-ID: <123046.rc644930736@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r644930736
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -24,13 +24,97 @@
>    </section>
>    <section xml:id="backward-incompatibilities">
>      <title>Backward Incompatibilities</title>
> -    <itemizedlist spacing="compact">
> +    <itemizedlist>

Note that this file is generated and the change here is due to regenerating the files. Apparently it changes the `spacing` once there is a second (or more?) items in a list.

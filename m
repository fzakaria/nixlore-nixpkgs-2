From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/gnome3: don't install epiphany default"
Date: Fri, 01 Jan 2021 09:49:52 +0000
Message-ID: <108107.rc550752030@nixpkgs.nixlore.dev>
In-Reply-To: <108107.patch.8ed99878944d@nixpkgs.nixlore.dev>
References: <108107@nixpkgs.nixlore.dev> <108107.patch.8ed99878944d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108107#discussion_r550752030
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -1337,13 +1337,6 @@ CREATE ROLE postgres LOGIN SUPERUSER;
> [...]
>     </listitem>
> -   <listitem>
> -    <para>
> -      The GNOME desktop manager no longer default installs <package>gnome3.epiphany</package>.
> -      It was chosen to do this as it has a usability breaking issue (see issue <link xlink:href="https://github.com/NixOS/nixpkgs/issues/98819">#98819</link>)
> -      that makes it unsuitable to be a default app.
> -    </para>
> -   </listitem>

\we should not retroactively alter 20.09 release notes. We could add an item that says it changed back in Okapi though.

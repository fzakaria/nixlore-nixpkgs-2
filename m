From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/gnome3: don't install epiphany default"
Date: Fri, 01 Jan 2021 10:09:05 +0000
Message-ID: <108107.rc550753409@nixpkgs.nixlore.dev>
In-Reply-To: <108107.rc550752030@nixpkgs.nixlore.dev>
References: <108107@nixpkgs.nixlore.dev> <108107.rc550752030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108107#discussion_r550753409
X-GitHub-Login: talyz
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

Well, I think it should be backported to 20.09, since it was done because of the webkitgtk issue. See #107981. If we want to preserve the release note history, we could add an additional item redacting the previous one, though.

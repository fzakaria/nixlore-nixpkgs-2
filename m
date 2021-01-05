From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/gnome3: don't install epiphany default"
Date: Tue, 05 Jan 2021 15:00:30 +0000
Message-ID: <108107.rc551985606@nixpkgs.nixlore.dev>
In-Reply-To: <108107.rc550752030@nixpkgs.nixlore.dev>
References: <108107@nixpkgs.nixlore.dev> <108107.rc550752030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108107#discussion_r551985606
X-GitHub-Login: worldofpeace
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

let's not remove this rl-2009. let's edit for the Okapi note to say it was readded. and then add a note below this saying that x & x change allowed it to be readded to defaults.

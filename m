From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: add release notes
Date: Sat, 22 Aug 2020 21:18:17 +0000
Message-ID: <95894.rc475139223@nixpkgs.nixlore.dev>
In-Reply-To: <95894.patch.e4e0c4b8cd2f@nixpkgs.nixlore.dev>
References: <95894@nixpkgs.nixlore.dev> <95894.patch.e4e0c4b8cd2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95894#discussion_r475139223
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -918,6 +918,21 @@ services.transmission.settings.rpc-bind-address = "0.0.0.0";
>        The packages <package>perl</package>, <package>rsync</package> and <package>strace</package> were removed from <option>systemPackages</option>. If you need them, install them again with `<xref linkend="opt-environment.systemPackages"/> = with pkgs; [ perl rsync strace ];` in your <filename>configuration.nix</filename>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Agda has been heavily reworked.
> +     <package>agda.mkDerivation</package> has been heavily changed and

This is only a semantic thing, but since `agda.mkDerivation` is a function, I'd probably not use `<package>` (and e.g. `<literal>` instead).

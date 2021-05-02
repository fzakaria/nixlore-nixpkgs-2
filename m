From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce: does not explicitly require a gvfs package
Date: Sun, 02 May 2021 17:30:31 +0000
Message-ID: <121046.rc624728525@nixpkgs.nixlore.dev>
In-Reply-To: <121046.rc624724914@nixpkgs.nixlore.dev>
References: <121046@nixpkgs.nixlore.dev> <121046.rc624724914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121046#discussion_r624728525
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -984,6 +984,24 @@ environment.systemPackages = [
> [...]
> +     GVfs. Until now Xfce4 was setting it to use a lighter version of
> +     GVfs (without support for samba). To avoid conflicts with other
> +     desktop environments this setting has been dropped. Users that
> +     still want it should add the following to their system
> +     configuration:
> +     <programlisting>
> +       <xref linkend="opt-services.gvfs.package" /> = pkgs.gvfs.override { samba = null; };
> +     </programlisting>

Do you mean the content of `programlisting`?
Fixed.

There are several occurrences of `programlisting` elements with  indented content like that on the document, though.

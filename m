From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: refine extraLayouts, add warnings an test commands
Date: Thu, 22 Apr 2021 10:00:42 +0000
Message-ID: <119952.rc618260782@nixpkgs.nixlore.dev>
In-Reply-To: <119952.rc617218887@nixpkgs.nixlore.dev>
References: <119952@nixpkgs.nixlore.dev> <119952.rc617218887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119952#discussion_r618260782
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -230,27 +230,55 @@ xkb_symbols &quot;us-greek&quot;
>    key &lt;LatZ&gt; { [ z, Z, Greek_zeta  ] };
>  };
>  </programlisting>
> +  <note>
>    <para>
> -   To install the layout, the filepath, a description and the list of
> -   languages must be given:
> +   The longest layout name will be the width of the layout indicator

i can't answer. it's not the file name (because the layout from the file "us" is called "en"), but that file doesn't contain the words "en" displayed in the widget.

i'll just delete this note.

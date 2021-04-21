From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: refine extraLayouts, add warnings an test commands
Date: Wed, 21 Apr 2021 06:22:21 +0000
Message-ID: <119952.rc617231985@nixpkgs.nixlore.dev>
In-Reply-To: <119952.patch.603707a13707@nixpkgs.nixlore.dev>
References: <119952@nixpkgs.nixlore.dev> <119952.patch.603707a13707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119952#discussion_r617231985
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -230,27 +230,55 @@ xkb_symbols &quot;us-greek&quot;
> [...]
> -   <literal>xkb_symbols</literal> block.
> +   The name <literal>us-greek</literal> must match the one given to
> +   the <literal>xkb_symbols</literal> block.
> +  </para>
> +  </note>
> +  <note>
> +  <para>
> +   Make sure that your XKB file compiles and works fine!

I would put this note *after* the instruction for testing the layout.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: refine extraLayouts, add warnings an test commands
Date: Wed, 21 Apr 2021 06:05:18 +0000
Message-ID: <119952.rc617224401@nixpkgs.nixlore.dev>
In-Reply-To: <119952.patch.603707a13707@nixpkgs.nixlore.dev>
References: <119952@nixpkgs.nixlore.dev> <119952.patch.603707a13707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119952#discussion_r617224401
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -230,27 +230,55 @@ xkb_symbols &quot;us-greek&quot;
> [...]
> +<prompt>$ </prompt>echo "$(nix-build --no-out-link '&lt;nixpkgs&gt;' -A xorg.xkeyboardconfig)/etc/X11/xkb/"
> +</screen>
> +  </para>
> +  <para>
> +   Once the configuration is applied, and you did a logout/login
> +   cycle, the layout should be ready to use: try it by running
> +   <literal>setxkbmap us-greek</literal> and type
> +   <literal>&lt;alt&gt;+a</literal> (it may not get applied in your

Why is this? As far as I know all X and even wayland applications use xkb.

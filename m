From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:51:52 +0000
Message-ID: <107382.rc578803241@nixpkgs.nixlore.dev>
In-Reply-To: <107382.rc578785556@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.rc578785556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578803241
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/renaming-interfaces.xml b/nixos/doc/manual/configuration/renaming-interfaces.xml
> @@ -0,0 +1,67 @@
> [...]
> +   example, we assign the name <literal>wan</literal> to the interface
> +   with MAC address <literal>52:54:00:12:01:01</literal> using a
> +   netword link unit:
> +  </para>
> +  <programlisting>
> + <link linkend="opt-systemd.network.links">systemd.network.links."10-wan"</link> = {
> +   matchConfig.MACAddress = "52:54:00:12:01:01";
> +   linkConfig.Name = "wa";

Fixed.

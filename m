From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:20:11 +0000
Message-ID: <107382.rc578785082@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.aafaf3ba97c2@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.aafaf3ba97c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578785082
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/renaming-interfaces.xml b/nixos/doc/manual/configuration/renaming-interfaces.xml
> @@ -0,0 +1,67 @@
> [...]
> +
> + <para>
> +  NixOS uses the udev
> +  <link xlink:href="https://systemd.io/PREDICTABLE_INTERFACE_NAMES/">predictable naming scheme</link>
> +  to assign names to network interfaces. This means that by default
> +  cards are not given the traditional names like
> +  <literal>eth0</literal> or <literal>eth1</literal>, whose order can
> +  change unpredictably across reboots. Instead, using on physical

```suggestion
  change unpredictably across reboots. Instead, using physical
```

or "relying on"/"taking into consideration"…

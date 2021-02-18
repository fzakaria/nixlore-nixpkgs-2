From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:22:34 +0000
Message-ID: <107382.rc578786191@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.d683d26d899c@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.d683d26d899c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578786191
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -91,6 +91,16 @@
> [...]
> 
>    <itemizedlist>
> +   <listitem>
> +    <para>
> +     If you are using <option>services.udev.extraRules</option> to assign
> +     custom names to network interfaces, this may stop working due to a change
> +     in the initialisation of dhcpcd and systemd networkd. To avoid this, either
> +     switch to <option>services.udev.initrdRules</option> or see the new

```suggestion
     move them to <option>services.udev.initrdRules</option> or see the new
```

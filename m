From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Mon, 14 Mar 2022 13:09:29 +0000
Message-ID: <164034.rc825928598@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r825928598
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -95,7 +100,7 @@
>  my $new_init_interface_version = read_file("$out/init-interface-version");
> 
>  if ($new_init_interface_version ne $cur_init_interface_version) {
> -    print STDERR <<EOF;
> +    print STDERR <<'EOF';
>  Warning: the new NixOS configuration has an ‘init’ that is
>  incompatible with the current configuration.  The new configuration
>  won\'t take effect until you reboot the system.

Can unescape the `\'` now.

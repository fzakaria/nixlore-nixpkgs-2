From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 24 Jun 2020 18:29:09 +0000
Message-ID: <91213.rc445089869@nixpkgs.nixlore.dev>
In-Reply-To: <91213.rc444834615@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev> <91213.rc444834615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#discussion_r445089869
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -657,6 +657,11 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       since Nextcloud doesn't support upgrades across multiple major versions.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The packages perl, rsync and strace where removed from systemPackages. If you need them, install them again with <literal>environment.systemPackages = with pkgs; [ perl rsync strace ];</literal> in your <literal>configuration.nix</literal>.

Thanks. I'm not sure if it's worth the effort when we switch the documentation format and there might just be ```.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geoclue2: Use our own mozilla API key
Date: Wed, 14 Apr 2021 13:04:19 +0000
Message-ID: <119383.rc613227790@nixpkgs.nixlore.dev>
In-Reply-To: <119383.rc613223008@nixpkgs.nixlore.dev>
References: <119383@nixpkgs.nixlore.dev> <119383.rc613223008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119383#discussion_r613227790
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/add-option-for-installation-sysconfdir.patch b/pkgs/development/libraries/geoclue/add-option-for-installation-sysconfdir.patch
> @@ -65,17 +65,20 @@ index fde6fa3..39b7b0a 100644
> [...]
>  --- a/meson_options.txt
>  +++ b/meson_options.txt
> -@@ -34,3 +34,6 @@ option('systemd-system-unit-dir',
> +@@ -34,6 +34,9 @@ option('systemd-system-unit-dir',
>   option('dbus-srv-user',
>          type: 'string', value: 'root',
>          description: 'The user (existing) as which the service will run')
>  +option('sysconfdir_install',

No, this is Nix specific thing, will need to add a comment.

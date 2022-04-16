From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Support create database locally
Date: Sat, 16 Apr 2022 15:34:47 +0000
Message-ID: <150858.rc851642691@nixpkgs.nixlore.dev>
In-Reply-To: <150858.patch.9103d41a9ded@nixpkgs.nixlore.dev>
References: <150858@nixpkgs.nixlore.dev> <150858.patch.9103d41a9ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150858#discussion_r851642691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -272,6 +286,7 @@ in {
>          default = null;
>          description = ''
>            The full path to a file that contains the database password.
> +          Not used if <literal>createLocally</literal> is set.

Not sure if I understand why it isn't used.

Also, please reference options with `<xref linkend="opt-services.nextcloud.foobar" />`.

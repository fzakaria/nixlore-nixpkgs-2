From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: Templates for LibreOffice Impress
Date: Wed, 05 Aug 2020 20:23:38 +0000
Message-ID: <94753.rc465982167@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753#discussion_r465982167
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,4 +1,4 @@
> -{ libreoffice, runCommand, dbus, bash }:
> +{ libreoffice, runCommand, dbus, bash, plugins }:

you add the argument but don't use it...

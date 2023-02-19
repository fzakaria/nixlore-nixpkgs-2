From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: init at 2023.01.17
Date: Sun, 19 Feb 2023 14:10:38 +0000
Message-ID: <216098.rc1111244414@nixpkgs.nixlore.dev>
In-Reply-To: <216098.rc1105208022@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev> <216098.rc1105208022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098#discussion_r1111244414
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  buildInputs = [
> +    gnome-themes-extra

By removing the dependence from buildInputs, the dependence will have to be explicitly listed in the system configuration file. It is a runtime dependence.

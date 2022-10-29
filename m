From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add package paper-note
Date: Sat, 29 Oct 2022 13:37:36 +0000
Message-ID: <198370.rc1008702155@nixpkgs.nixlore.dev>
In-Reply-To: <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev> <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370#discussion_r1008702155
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    vala
> +    pkg-config
> +    wrapGAppsHook4
> +    appstream-glib
> +    desktop-file-utils
> +    libadwaita
> +    libgee
> +    gtksourceview5

Actually, libadwaita, libgee, gtksourceview5 can stay in buildInputs

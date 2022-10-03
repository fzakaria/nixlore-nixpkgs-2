From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elektroid: init at 2.1
Date: Mon, 03 Oct 2022 07:54:46 +0000
Message-ID: <194130.rc985479783@nixpkgs.nixlore.dev>
In-Reply-To: <194130.patch.544812f6bbb2@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev> <194130.patch.544812f6bbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130#discussion_r985479783
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    autoreconfHook
> +    gtk3
> +    pkg-config
> +    gettext
> +    json-glib
> +    automake
> +    autoconf
> +    libtool

Should some of these go to nativeBuildInputs? https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/build-tools-in-build-inputs.md

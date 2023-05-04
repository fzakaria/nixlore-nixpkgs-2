From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butt: init at 0.1.37
Date: Thu, 04 May 2023 13:41:28 +0000
Message-ID: <229856.rc1185035533@nixpkgs.nixlore.dev>
In-Reply-To: <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
References: <229856@nixpkgs.nixlore.dev> <229856.patch.4421059915b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229856#discussion_r1185035533
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/butt/default.nix b/pkgs/applications/audio/butt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # remove advertising
> +    substituteInPlace src/FLTK/flgui.cpp \
> +      --replace 'idata_radio_co_badge, 124, 61, 4,' 'nullptr, 0, 0, 0,'
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [

Alphabetical ordering, please.

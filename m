From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 11:22:51 +0000
Message-ID: <88767.rc429626082@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429626082
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    providedSessions = [
> +     "sm.puri.Phosh"
> +    ];
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A pure Wayland shell prototype for GNOME on mobile devices";
> +    homepage = https://source.puri.sm/Librem5/phosh;

Please use quotes for URLs (as per RFC45)

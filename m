From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] identity: init at 0.5.0
Date: Wed, 29 Mar 2023 13:57:30 +0000
Message-ID: <223048.rc1151988275@nixpkgs.nixlore.dev>
In-Reply-To: <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
References: <223048@nixpkgs.nixlore.dev> <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223048#discussion_r1151988275
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-libav

Order alphabetically.

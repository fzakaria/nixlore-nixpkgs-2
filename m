From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 18:00:49 +0000
Message-ID: <242943.rc1293799035@nixpkgs.nixlore.dev>
In-Reply-To: <242943.rc1293197025@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.rc1293197025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1293799035
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gst-plugins-good
> +    gstreamer
> +  ]);
> +
> +  meta = with lib; {
> +    description = "A beautiful, fast, fluent, light weight music player written in GTK4";
> +    homepage = "https://gitlab.gnome.org/neithern/g4music";
> +    license = licenses.gpl3;

You're right, I just mistaken the licenses.gpl3Only with the licenses.gpl3

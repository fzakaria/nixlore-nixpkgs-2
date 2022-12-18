From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuner: init at 1.5.1
Date: Sun, 18 Dec 2022 12:23:26 +0000
Message-ID: <206687.rc1051590482@nixpkgs.nixlore.dev>
In-Reply-To: <206687.patch.55c8cbb4c2a4@nixpkgs.nixlore.dev>
References: <206687@nixpkgs.nixlore.dev> <206687.patch.55c8cbb4c2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206687#discussion_r1051590482
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tuner/default.nix b/pkgs/applications/audio/tuner/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libgee
> +    glib
> +    gtk3
> +    pantheon.granite
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-bad
> +  ] ++ gst_plugins;

```suggestion
  ];
```

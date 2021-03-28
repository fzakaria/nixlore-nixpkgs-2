From: "wandersoncferreira" <wandersoncferreira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-for-linux: init-at 1.1.5
Date: Sun, 28 Mar 2021 22:22:49 +0000
Message-ID: <117908.rc602941530@nixpkgs.nixlore.dev>
In-Reply-To: <117908.rc602931345@nixpkgs.nixlore.dev>
References: <117908@nixpkgs.nixlore.dev> <117908.rc602931345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117908#discussion_r602941530
X-GitHub-Login: wandersoncferreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-libav
> +    pcre
> +  ];
> +
> +  dontStrip = true;
> +  dontPatchELF = true;

Do not break the binary. Thanks for pointing out. Removed from latest

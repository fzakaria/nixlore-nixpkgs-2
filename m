From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Tue, 25 Oct 2022 21:09:41 +0000
Message-ID: <196855.rc1004967284@nixpkgs.nixlore.dev>
In-Reply-To: <196855.rc1002325584@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.rc1002325584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1004967284
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tauray is a real-time rendering framework, with a focus on distributed computing, scalability, portability and low latency.";
> +    homepage = "https://github.com/vga-group/tauray";
> +    license = licenses.lgpl21Only;
> +    maintainers = with maintainers; [ jansol ];
> +  };

Darwin is untested and kind of pointless since moltenVK does not have ray tracing extensions available (for now) but it *should* work and there is a rasterizer mode too, so adding the platform anyway.

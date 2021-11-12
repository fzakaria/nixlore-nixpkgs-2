From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Fri, 12 Nov 2021 15:25:23 +0000
Message-ID: <142708.rc748375379@nixpkgs.nixlore.dev>
In-Reply-To: <142708.rc744112224@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.rc744112224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r748375379
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    exec = "gaphor";
> +    icon = "gaphor";
> +    comment = meta.description;
> +    desktopName = "Gaphor";
> +  };
> +
> +  postInstall = ''
> +    install -Dm644 $out/lib/python3.9/site-packages/gaphor/ui/icons/hicolor/scalable/apps/org.gaphor.Gaphor.svg $out/share/pixmaps/gaphor.svg

Done

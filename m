From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Fri, 15 Apr 2022 03:49:05 +0000
Message-ID: <167113.rc851039389@nixpkgs.nixlore.dev>
In-Reply-To: <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.patch.612aa9dc284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r851039389
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -1,179 +1,37 @@
> [...]
> -    xdg-utils # xdg-open needed to open URLs
> -    python
> -    # currently they want python 3.6 which is EOL
> -    #python3
> -  ];
> +rec {
> +
> +  stable = generic {

Im digging the `generic` pattern :slightly_smiling_face:

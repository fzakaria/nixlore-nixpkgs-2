From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wxGTK30-gtk2,wxGTK30-gtk3: add missing buildInput on Darwin
Date: Fri, 17 Jun 2022 11:59:29 +0000
Message-ID: <177827.rc900050332@nixpkgs.nixlore.dev>
In-Reply-To: <177827.patch.0b06db69f50d@nixpkgs.nixlore.dev>
References: <177827@nixpkgs.nixlore.dev> <177827.patch.0b06db69f50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177827#discussion_r900050332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -7,6 +7,8 @@
>  , pango
>  , pkg-config
>  , wxGTK
> +# darwin deps

We don't really need such comments :)

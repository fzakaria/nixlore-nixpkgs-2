From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wxGTK30-gtk2,wxGTK30-gtk3: add missing buildInput on Darwin
Date: Fri, 17 Jun 2022 16:31:35 +0000
Message-ID: <177827.rc900308758@nixpkgs.nixlore.dev>
In-Reply-To: <177827.rc900050332@nixpkgs.nixlore.dev>
References: <177827@nixpkgs.nixlore.dev> <177827.rc900050332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177827#discussion_r900308758
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -7,6 +7,8 @@
>  , pango
>  , pkg-config
>  , wxGTK
> +# darwin deps

I said the same three years ago...

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isso: 0.12.6.2 -> 0.13.0
Date: Mon, 22 May 2023 18:40:42 +0000
Message-ID: <233399.rc1200898004@nixpkgs.nixlore.dev>
In-Reply-To: <233399.rc1200893785@nixpkgs.nixlore.dev>
References: <233399@nixpkgs.nixlore.dev> <233399.rc1200893785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233399#discussion_r1200898004
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -33,16 +29,21 @@ with python3Packages; buildPythonApplication rec {
>      werkzeug
>      bleach
>      flask-caching
> +    sphinx

right

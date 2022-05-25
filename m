From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Wed, 25 May 2022 08:21:19 +0000
Message-ID: <173520.rc881363452@nixpkgs.nixlore.dev>
In-Reply-To: <173520.rc881030403@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev> <173520.rc881030403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#discussion_r881363452
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, libwebp
> +, optipng
> +, pngquant
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "curtail";
> +  version = "1.3.0";

I don’t see why? The format declaration is already the first build-related instruction after the inputs.
Why remove the comment? Isn’t it helpful?

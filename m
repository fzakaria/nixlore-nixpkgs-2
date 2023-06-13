From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 06:51:11 +0000
Message-ID: <237494.rc1227613727@nixpkgs.nixlore.dev>
In-Reply-To: <237494.rc1227610341@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev> <237494.rc1227610341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#discussion_r1227613727
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    url = "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
> +    hash = "sha256-qpLxOGphR9iHvtb8AZZaMict/g8wLkL7Dhr4mt3LZdk=";
> +  };
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;
> +  };
> +in
> +  appimageTools.wrapType2 rec {

Reminds me to fix my nix-mode setup.. fixed! xD

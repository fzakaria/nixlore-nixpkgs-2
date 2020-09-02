From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: init at 1.0.1
Date: Wed, 02 Sep 2020 15:51:34 +0000
Message-ID: <96934.rc482179298@nixpkgs.nixlore.dev>
In-Reply-To: <96934.rc481964481@nixpkgs.nixlore.dev>
References: <96934@nixpkgs.nixlore.dev> <96934.rc481964481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96934#discussion_r482179298
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "f3d";
> +  version = "1.0.1";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.kitware.com/f3d/f3d.git";
> +    rev = "a63df3d4b67880b54f60b9b946ab0eaaad108b06";
> +    sha256 = "0a6r0jspkhl735f6zmnhby1g4dlmjqd5izgsp5yfdcdhqj4j63mg";
> +  };

Changed.

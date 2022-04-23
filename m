From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 23 Apr 2022 03:18:29 +0000
Message-ID: <165715.rc856836022@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r856836022
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    typing-extensions
> +    opencv3
> +  ];
> +  pythonImportsCheck = [ "qudida" ];
> +
> +  ## This post patch creates a requirements.txt which is used by setup.py if it exists
> +  ## otherwise it gets the same dependencies plus opencv-python hardcoded
> +  ## the subsitute stops it from fishing for a source of opencv which we provide with opencv3

Typo: "subsitute" (here and the copy-paste of this comment.

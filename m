From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.detectron2: init at 0.2.1
Date: Sun, 25 Apr 2021 09:26:51 +0000
Message-ID: <120517.rc619783234@nixpkgs.nixlore.dev>
In-Reply-To: <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev> <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517#discussion_r619783234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pytestrunner
> +  ];
> +
> +  meta = with lib; {
> +    description = "Facebooks's next-generation platform for object detection, segmentation and other visual recognition tasks";
> +    homepage = "https://github.com/facebookresearch/detectron2";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Missing maintainer.

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add mediapipe
Date: Sun, 30 Oct 2022 09:14:22 +0000
Message-ID: <196708.rc1008818388@nixpkgs.nixlore.dev>
In-Reply-To: <196708.patch.38272d981103@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev> <196708.patch.38272d981103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708#discussion_r1008818388
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pname = "mediapipe";
> +  version = "0.8.11";
> +  python =
> +    let
> +      packageOverrides = self:
> +        super: {
> +          opencv4 = super.opencv4.override {
> +            enableGtk2 = true;

suggestion: list APIs that require gtk2

From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 06:52:01 +0000
Message-ID: <237494.rc1227614523@nixpkgs.nixlore.dev>
In-Reply-To: <237494.rc1227613775@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev> <237494.rc1227613775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#discussion_r1227614523
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  lib,
> +}: let
> +  pname = "upscayl";
> +  version = "2.5.5";
> +  name = "${pname}-${version}";

That works too, but thought why make it more entries than one.

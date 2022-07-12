From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.54 -> 0.3.55, V4L2 fixes
Date: Tue, 12 Jul 2022 21:13:58 +0000
Message-ID: <181216.rc919432527@nixpkgs.nixlore.dev>
In-Reply-To: <181216.rc919055259@nixpkgs.nixlore.dev>
References: <181216@nixpkgs.nixlore.dev> <181216.rc919055259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181216#discussion_r919432527
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -69,13 +69,14 @@ let
> [...]
> +    version = "0.3.55";
>  
>      outputs = [
>        "out"
>        "lib"
>        "pulse"
>        "jack"
> +      "v4l2"

Removed the separate output.

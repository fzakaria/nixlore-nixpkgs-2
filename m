From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.54 -> 0.3.55, V4L2 fixes
Date: Tue, 12 Jul 2022 21:12:52 +0000
Message-ID: <181216.rc919431811@nixpkgs.nixlore.dev>
In-Reply-To: <181216.rc919055259@nixpkgs.nixlore.dev>
References: <181216@nixpkgs.nixlore.dev> <181216.rc919055259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181216#discussion_r919431811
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

I mostly did this to avoid the v4l2 dependency in case you don't want to use it. But it seems like the dependency is still there in the main executable so that didn't go as planned :(

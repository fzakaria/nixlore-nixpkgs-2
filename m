From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.58 -> 0.3.59
Date: Sun, 09 Oct 2022 00:57:44 +0000
Message-ID: <194496.rc990714225@nixpkgs.nixlore.dev>
In-Reply-To: <194496.patch.9b734d1239f6@nixpkgs.nixlore.dev>
References: <194496@nixpkgs.nixlore.dev> <194496.patch.9b734d1239f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194496#discussion_r990714225
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblc3/default.nix b/pkgs/development/libraries/liblc3/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitHub
> +, meson
> +, ninja
> +}:
> +
> +let
> +  name = "liblc3";
> +  version = "1.0.0";

`1.0.1` was released: https://github.com/google/liblc3/releases/tag/v1.0.1

From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Sat, 06 Jun 2020 17:47:35 +0000
Message-ID: <89262.rc436287273@nixpkgs.nixlore.dev>
In-Reply-To: <89262.rc436001816@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.rc436001816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r436287273
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix b/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "simple-mpv-ui";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-dynaMIX";
> +    repo = "simple-mpv-webui";
> +    rev = "806d2a1465985ebe54e549ea94fec2f0d0c83dcf";

Applied and amended. Thanks for the suggestion!

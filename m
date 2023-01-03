From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use ffmpeg_5
Date: Tue, 03 Jan 2023 16:11:43 +0000
Message-ID: <208889.rc1060734586@nixpkgs.nixlore.dev>
In-Reply-To: <208889.rc1060693147@nixpkgs.nixlore.dev>
References: <208889@nixpkgs.nixlore.dev> <208889.rc1060693147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208889#discussion_r1060734586
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -129,7 +129,7 @@ in stdenv.mkDerivation rec {
>    ++ lib.optionals waylandSupport [ wayland-scanner ];
>  
>    buildInputs = [
> -    ffmpeg
> +    ffmpeg_5

> Because of some dark magic about splicing, this is being discouraged.

Would like more context about this.

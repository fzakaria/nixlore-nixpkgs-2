From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: add libpulseaudio as optional dependency
Date: Thu, 10 Feb 2022 15:02:33 +0000
Message-ID: <157940.rc803768245@nixpkgs.nixlore.dev>
In-Reply-To: <157940.rc802582893@nixpkgs.nixlore.dev>
References: <157940@nixpkgs.nixlore.dev> <157940.rc802582893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157940#discussion_r803768245
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -12,6 +12,7 @@
>  , proprietaryCodecs ? false, vivaldi-ffmpeg-codecs ? null
>  , enableWidevine ? false, vivaldi-widevine ? null
>  , commandLineArgs ? ""
> +, pulseSupport ? false, libpulseaudio ? null

i've updated the branch, would you like to test it as well?

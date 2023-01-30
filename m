From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: option to enable speech synthesis
Date: Mon, 30 Jan 2023 22:34:36 +0000
Message-ID: <210453.rc1091239824@nixpkgs.nixlore.dev>
In-Reply-To: <210453.rc1071298134@nixpkgs.nixlore.dev>
References: <210453@nixpkgs.nixlore.dev> <210453.rc1071298134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210453#discussion_r1091239824
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -82,6 +83,7 @@ let
>              ++ lib.optional sndioSupport sndio
>              ++ lib.optional jackSupport libjack2
>              ++ lib.optional smartcardSupport opensc
> +            ++ lib.optional (cfg.speechSynthesisSupport or false) speechd

I don't think we need to be overly pedantic here. Like, what is even the benefit?

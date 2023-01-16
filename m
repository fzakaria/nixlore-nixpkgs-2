From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: option to enable speech synthesis
Date: Mon, 16 Jan 2023 14:19:34 +0000
Message-ID: <210453.rc1071298134@nixpkgs.nixlore.dev>
In-Reply-To: <210453.patch.38072997c528@nixpkgs.nixlore.dev>
References: <210453@nixpkgs.nixlore.dev> <210453.patch.38072997c528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210453#discussion_r1071298134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -82,6 +83,7 @@ let
>              ++ lib.optional sndioSupport sndio
>              ++ lib.optional jackSupport libjack2
>              ++ lib.optional smartcardSupport opensc
> +            ++ lib.optional (cfg.speechSynthesisSupport or false) speechd

There should be a default value in crg that the fallback here is not required.

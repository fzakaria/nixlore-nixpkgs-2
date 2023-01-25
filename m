From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: option to enable speech synthesis
Date: Wed, 25 Jan 2023 08:44:04 +0000
Message-ID: <210453.rc1086347349@nixpkgs.nixlore.dev>
In-Reply-To: <210453.rc1071298134@nixpkgs.nixlore.dev>
References: <210453@nixpkgs.nixlore.dev> <210453.rc1071298134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210453#discussion_r1086347349
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -82,6 +83,7 @@ let
>              ++ lib.optional sndioSupport sndio
>              ++ lib.optional jackSupport libjack2
>              ++ lib.optional smartcardSupport opensc
> +            ++ lib.optional (cfg.speechSynthesisSupport or false) speechd

@SuperSandro2000 Would you mind clarifying? I'm sorry, I did not understand the problem, I think.

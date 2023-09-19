From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 19 Sep 2023 16:50:38 +0000
Message-ID: <253218.rc1330432118@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1316842701@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1316842701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1330432118
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,10 +25,16 @@
>  , msaClientID ? null
>  , gamemodeSupport ? stdenv.isLinux
>  , textToSpeechSupport ? stdenv.isLinux
> +, waylandSupport ? false
> +, shellWrapper ? waylandSupport

i will not be approving this pr then. i see no reason to have a user facing option that only adds runtime costs, especially when a comment - something that could provide much more information at zero cost - could be used in its place.

if you have a better reason as to why an assertion better helps in "figuring out how this works" than a comment, please let me know. in the meantime, "i will not remove the assertion" with no further elaboration or compromise will be a blocker

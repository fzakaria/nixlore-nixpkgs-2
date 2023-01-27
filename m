From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 01:19:43 +0000
Message-ID: <212755.rc1088497898@nixpkgs.nixlore.dev>
In-Reply-To: <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1088497898
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "A free/open-source library for quantitative finance";
> +    homepage = "https://quantlib.org";
> +    platforms = platforms.unix;
> +    license = licenses.quantlib;

Not entirely sure about how licensing works, are we allowed to just use bsd3 here? Also the license page links to the bsd2 license but includes the text of bsd3 license for some reason

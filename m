From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 24 Jan 2022 10:05:59 +0000
Message-ID: <152113.rc790584063@nixpkgs.nixlore.dev>
In-Reply-To: <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r790584063
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +              for program in $out/libs/*; do
> +                isELF "$program" || continue
> +                if [[ "$program" != *"libcudnn_cnn_infer"* ]];then
> +                  echo $program
> +                  addOpenGLRunpath "$program"
> +                fi
> +              done
> +      '';

Indentation here seems odd, any reason for that?

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Tue, 10 Oct 2023 18:12:47 +0000
Message-ID: <229149.rc1353084706@nixpkgs.nixlore.dev>
In-Reply-To: <229149.patch.fc4ae28f0ae9@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.patch.fc4ae28f0ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1353084706
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -101,7 +101,8 @@ python3.pkgs.buildPythonApplication {
>    in
>      ''
>      makeWrapperArgs+=(
> -      "''${gappsWrapperArgs[@]}"
> +      # exclusively use values from wrapper
> +      --unset QT_PLUGIN_PATH

I don't understand this.

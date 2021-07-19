From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added krunner-symbols
Date: Mon, 19 Jul 2021 02:22:12 +0000
Message-ID: <130588.rc671946295@nixpkgs.nixlore.dev>
In-Reply-To: <130588.patch.4ac8c881c378@nixpkgs.nixlore.dev>
References: <130588@nixpkgs.nixlore.dev> <130588.patch.4ac8c881c378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130588#discussion_r671946295
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/krunner-symbols.nix b/pkgs/desktops/plasma-5/3rdparty/addons/krunner-symbols.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [ "-DLOCATION_CONFIG=share/config" ];
> +
> +  meta = with lib; {
> +    description = "A little krunner plugin (Plasma 5) to retrieve unicode symbols, or any other string, based on a corresponding keyword";
> +    homepage = "https://github.com/domschrei/krunner-symbols";
> +    license = licenses.gpl3;

Fairly sure `licenses.gpl3` is deprecated, I believe you're supposed to use `licenses.gpl3Only` or `licenses.gpl3Plus` now.

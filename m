From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Thu, 03 Jun 2021 15:08:20 +0000
Message-ID: <125070.rc644876641@nixpkgs.nixlore.dev>
In-Reply-To: <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev> <125070.patch.aee5fce4265e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#discussion_r644876641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # Needed for static linking
> +  preConfigure = ''
> +    export LIBRARY_PATH=${libXNVCtrl}/lib:${libX11}/lib:${libXext}/lib
> +  '';
> +
> +
> +  meta = with lib; {

```suggestion
  '';

  meta = with lib; {
```

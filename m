From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Thu, 14 Jan 2021 06:54:35 +0000
Message-ID: <109315.rc557077207@nixpkgs.nixlore.dev>
In-Reply-To: <109315.patch.cef94edcf8cc@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev> <109315.patch.cef94edcf8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#discussion_r557077207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildCommand = ''
> +    mkdir -p $out/baseq3
> +    install -Dm444 $src/xcsv_bq3hi-res.pk3 $out/baseq3/xcsv_bq3hi-res.pk3
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

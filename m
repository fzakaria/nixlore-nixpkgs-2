From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydron: unstable-2019-02-17 -> 3.0.4
Date: Mon, 11 Jan 2021 18:14:47 +0000
Message-ID: <107810.rc555245833@nixpkgs.nixlore.dev>
In-Reply-To: <107810.patch.f398566d3a29@nixpkgs.nixlore.dev>
References: <107810@nixpkgs.nixlore.dev> <107810.patch.f398566d3a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107810#discussion_r555245833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
> @@ -1,22 +1,22 @@
> [...]
>  
> -  buildInputs = [ ffmpeg-full graphicsmagick quicktemplate easyjson ];
> +  vendorSha256 = "1ngig5zw0gf1mkjjsfvvn09rncb36rg274cbi3glp8wzfcr8aip3";
> +  runVend = true;
> +
> +  buildInputs = [ ffmpeg ];
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

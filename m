From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-keylight-exporter: init at 0.1.1
Date: Tue, 09 Jun 2020 20:40:03 +0000
Message-ID: <89810.rc437704335@nixpkgs.nixlore.dev>
In-Reply-To: <89810.patch.51da4293f5fb@nixpkgs.nixlore.dev>
References: <89810@nixpkgs.nixlore.dev> <89810.patch.51da4293f5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89810#discussion_r437704335
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/keylight-exporter.nix b/pkgs/servers/monitoring/prometheus/keylight-exporter.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "keylight-exporter";
> +  version = "0.1.1";
> +
> +  goPackagePath = "github.com/mdlayher/keylight_exporter";

Not needed with `buildGoModule`.
```suggestion
```

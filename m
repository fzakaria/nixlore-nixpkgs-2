From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 10:51:55 +0000
Message-ID: <123426.rc634265410@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634265410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
> @@ -0,0 +1,69 @@
> [...]
> +      ''nodename="${nd.nodename}"'' else
> +      ''ip="${nd.ip}"''}'';
> +  addAllNetDev = xs: lib.concatStringsSep "\n" (map addNetDev xs);
> +in
> +
> +stdenv.mkDerivation {
> +
> +  name = "brscan5-etc-files-1.2.6-0";

```suggestion
stdenv.mkDerivation {
  pname = "brscan5-etc-files";
  version = "1.2.6-0";
```

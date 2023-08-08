From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/eris-server: init
Date: Tue, 08 Aug 2023 09:20:23 +0000
Message-ID: <246029.rc1286849285@nixpkgs.nixlore.dev>
In-Reply-To: <246029.patch.354821c1e8e3@nixpkgs.nixlore.dev>
References: <246029@nixpkgs.nixlore.dev> <246029.patch.354821c1e8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246029#discussion_r1286849285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/eris-server.nix b/nixos/modules/services/network-filesystems/eris-server.nix
> @@ -0,0 +1,103 @@
> [...]
> +  stateDirectoryPath = "\${STATE_DIRECTORY}";
> +in {
> +
> +  options.services.eris-server = {
> +
> +    enable = lib.mkEnableOption "an ERIS server";
> +
> +    package = lib.mkOption {

We should use mkPackageOptionMd here

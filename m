From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Tue, 27 Jun 2023 09:00:40 +0000
Message-ID: <239916.rc1243388770@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242194967@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242194967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1243388770
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +in
> +{
> +  options = {
> +    services.transfer-sh = {
> +
> +      enable = mkEnableOption "transfer-sh setup";
> +
> +      package = mkOption {

fixed

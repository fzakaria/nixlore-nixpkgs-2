From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 15 Apr 2021 20:32:02 +0000
Message-ID: <119110.rc614372530@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc613666627@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc613666627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r614372530
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,431 @@
> [...]
> +in {
> +  options.services.peertube = {
> +    enable = lib.mkEnableOption "Enable Peertube’s service";
> +
> +    user = lib.mkOption {
> +      type = lib.types.str;
> +      default = "peertube";
> +      description = "User account under which Peertube runs";

Exactly. Please add `.` to the end of each description.

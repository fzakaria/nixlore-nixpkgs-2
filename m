From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 01:45:37 +0000
Message-ID: <244907.rc1271368185@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271368075@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271368075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271368185
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/defaults.nix b/nixos/modules/system/boot/loader/defaults.nix
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  meta = {
> +    maintainers = with maintainers; [ raitobezarius ];
> +  };
> +
> +  options.boot.loader.defaults = utils.mkLoaderOption {
> +    enable = mkOption {
> +      # make me readonly

awesome

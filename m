From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/fossil-server: init
Date: Sat, 31 Oct 2020 12:37:52 +0000
Message-ID: <102221.rc515493156@nixpkgs.nixlore.dev>
In-Reply-To: <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev> <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221#discussion_r515493156
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +    nocompress = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Do not compress HTTP replies";
> +    };
> +
> +    nojail = mkOption {

From *quickly* reviewing documentation it seems like this option doesn't provide any real value when you're using `systemd`.

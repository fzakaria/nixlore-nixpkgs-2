From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 14 Jul 2023 16:59:57 +0000
Message-ID: <242467.rc1263947881@nixpkgs.nixlore.dev>
In-Reply-To: <242467.rc1262975730@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.rc1262975730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1263947881
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
> @@ -0,0 +1,213 @@
> [...]
> +            # The SSH server configuration.
> +            ssh = {
> +              # The address on which the SSH server will listen.
> +              listen_addr = ":23231";
> +
> +              # The public URL of the SSH server.
> +              # This is the address that will be used to clone repositories.
> +              public_url = "ssh://localhost:23231";

0 through 1023 are reserved.

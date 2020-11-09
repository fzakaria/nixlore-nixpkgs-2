From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 15:56:08 +0000
Message-ID: <103138.rc519920620@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519480140@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519480140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519920620
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,270 @@
> [...]
> +      networking.firewall.enable = false;
> +      environment.systemPackages = with pkgs; [
> +        postgresql
> +        (provision-db pkgs)
> +        (provision-secrets pkgs)
> +        (provision-user pkgs)
> +        sudo
> +        strace

Not really, it was meant to be useful in case I'd need to interactively debug the test in the future.

Removed it.

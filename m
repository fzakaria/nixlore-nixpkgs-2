From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 19:45:49 +0000
Message-ID: <184586.rc934858852@nixpkgs.nixlore.dev>
In-Reply-To: <184586@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934858852
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sftpgo.nix b/nixos/tests/web-apps/sftpgo.nix
> @@ -0,0 +1,378 @@
> [...]
> +        enable = true;
> +        ensureDatabases = [ "sftpgo" ];
> +        ensureUsers = [{
> +          name = "sftpgo";
> +          ensurePermissions."DATABASE sftpgo" = "ALL PRIVILEGES";
> +        }];
> +        # Do not listen on TCP if already using Unix sockets
> +        settings.listen_addresses = mkForce "";

.

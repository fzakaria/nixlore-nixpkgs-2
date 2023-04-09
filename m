From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sun, 09 Apr 2023 00:24:03 +0000
Message-ID: <225274.rc1161173589@nixpkgs.nixlore.dev>
In-Reply-To: <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161173589
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,621 @@
> [...]
> +    PUFFER_DAEMON_SFTP_HOST = joinHostPort cfg.daemon.sftp.host cfg.daemon.sftp.port;
> +    PUFFER_DAEMON_SFTP_KEY = cfg.daemon.sftp.keyFile;
> +    PUFFER_DAEMON_AUTH_URL = cfg.daemon.auth.url;
> +    PUFFER_DAEMON_AUTH_CLIENTID = cfg.daemon.auth.clientId;
> +    PUFFER_DAEMON_DATA_CRASHLIMIT = toStringOrNull cfg.daemon.data.crashLimit;
> +    PUFFER_DAEMON_DATA_MAXWSDOWNLOADSIZE = toStringOrNull cfg.daemon.data.maxWSDownloadSize;
> +    PUFFER_TOKEN_PUBLIC = cfg.token.public;
> +  });

Please see https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md.

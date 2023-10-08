From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Sun, 08 Oct 2023 14:12:10 +0000
Message-ID: <247037.rc1349703396@nixpkgs.nixlore.dev>
In-Reply-To: <247037.rc1342967459@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.rc1342967459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1349703396
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,95 @@
> [...]
> +        Group = "tang";
> +        DynamicUser = true;
> +        StateDirectory = "tang";
> +        RuntimeDirectory = "tang";
> +        StateDirectoryMode = "700";
> +        UMask = "0077";
> +        CapabilityBoundingSet = [ "" ];
> +        ExecStart = "${cfg.package}/libexec/tangd $STATE_DIRECTORY";

:+1:

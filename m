From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: allow systemd units to access /tmp/paperless
Date: Wed, 20 Sep 2023 17:15:06 +0000
Message-ID: <256323.rc1331954718@nixpkgs.nixlore.dev>
In-Reply-To: <256323.patch.0777099ae695@nixpkgs.nixlore.dev>
References: <256323@nixpkgs.nixlore.dev> <256323.patch.0777099ae695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256323#discussion_r1331954718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -320,7 +321,7 @@ in
>          # Enable internet access
>          PrivateNetwork = false;
>          # Restrict write access
> -        BindPaths = [];
> +        BindPaths = [ ];

Let's keep the diff minimal.
```suggestion
        BindPaths = [];
```

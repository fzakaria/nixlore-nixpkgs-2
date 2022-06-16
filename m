From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Thu, 16 Jun 2022 23:17:51 +0000
Message-ID: <175919.rc899635494@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r899635494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -36,6 +36,8 @@ py.pkgs.buildPythonApplication rec {
>      cronsim
>      segno
>      cryptography
> +    apprise
> +    minio

We should probably sort that list alphabetically.

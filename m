From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Tue, 10 Jan 2023 12:21:25 +0000
Message-ID: <208189.rc1065719932@nixpkgs.nixlore.dev>
In-Reply-To: <208189.patch.e99f342f1166@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev> <208189.patch.e99f342f1166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#discussion_r1065719932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -173,25 +193,41 @@ in
>          configFile = format.generate "nebula-config-${netName}.yml" settings;
>          in
>          {
> -          # Create systemd service for Nebula.
> +          # Create the systemd service for Nebula.

```suggestion
```

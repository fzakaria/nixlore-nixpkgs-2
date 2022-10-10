From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fwupd: Make daemon.conf structured
Date: Mon, 10 Oct 2022 14:48:51 +0000
Message-ID: <195341.rc991372587@nixpkgs.nixlore.dev>
In-Reply-To: <195341.patch.c4ae704be63c@nixpkgs.nixlore.dev>
References: <195341@nixpkgs.nixlore.dev> <195341.patch.c4ae704be63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195341#discussion_r991372587
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -120,6 +121,14 @@ in {
>            Which fwupd package to use.
>          '';
>        };
> +
> +      extraDaemonConfigs = mkOption {

I think we commonly use singular, so
```suggestion
      extraDaemonConfig = mkOption {
```

?

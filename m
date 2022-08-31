From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Wed, 31 Aug 2022 13:33:07 +0000
Message-ID: <181478.rc959592638@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r959592638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -173,6 +173,8 @@ Use `configure.packages` instead.
> 
>  - There is a new module for AMD SEV CPU functionality, which grants access to the hardware.
> 
> +- `services.nginx.virtualHosts.<name>` now supports `sslCiphers`, `sslProtocols` (nullable), `sslDhparam` and `recommendedTlsSettings`, same as `services.nginx`.

```suggestion
- `services.nginx.virtualHosts.<name>` now supports `sslCiphers`, `sslProtocols`, `sslDhparam` and `recommendedTlsSettings`, same as `services.nginx`.
```

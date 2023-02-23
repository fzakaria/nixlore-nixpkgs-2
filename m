From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Thu, 23 Feb 2023 07:10:49 +0000
Message-ID: <217536.rc1115302960@nixpkgs.nixlore.dev>
In-Reply-To: <217536.r1310702130@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.r1310702130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1115302960
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -266,3 +266,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.nomad.extraSettingsPlugins` has been fixed to allow more than one plugin in the path.
>  
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
> +
> +- The new option `services.caddy.enableReload` allows reloading the Caddy service instead of restarting it. Enabling this option requires the Caddy admin API to not be turned off.

```suggestion
- The new option `services.caddy.enableReload` allows reloading the Caddy service instead of restarting it if a config file is the only thing that changes. Enabling this option requires the Caddy admin API to not be turned off.
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 23:11:13 +0000
Message-ID: <207248.rc1149871622@nixpkgs.nixlore.dev>
In-Reply-To: <207248.patch.77d6fd36cfd5@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.patch.77d6fd36cfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1149871622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -187,6 +187,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - [services.xserver.videoDrivers](options.html#opt-services.xserver.videoDrivers) now defaults to the `modesetting` driver over device-specific ones. The `radeon`, `amdgpu` and `nouveau` drivers are still available, but effectively unmaintained and not recommended for use.
> 
> +- Now, to enable the HTTP3 protocol in nginx, need to activate the parameter `services.nginx.virtualHosts.<<name>>.quic = true;` which is responsible for activating the QUIC transport protocol.

```suggestion
- To enable the HTTP3 (QUIC) protocol for a nginx virtual host, set the `quic` attribute on it to true, e.g. `services.nginx.virtualHosts.<name>.quic = true;`.
```

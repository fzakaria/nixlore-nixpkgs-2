From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Tue, 28 Mar 2023 04:45:34 +0000
Message-ID: <207248.rc1150020677@nixpkgs.nixlore.dev>
In-Reply-To: <207248.rc1149871622@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.rc1149871622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1150020677
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -187,6 +187,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - [services.xserver.videoDrivers](options.html#opt-services.xserver.videoDrivers) now defaults to the `modesetting` driver over device-specific ones. The `radeon`, `amdgpu` and `nouveau` drivers are still available, but effectively unmaintained and not recommended for use.
> 
> +- Now, to enable the HTTP3 protocol in nginx, need to activate the parameter `services.nginx.virtualHosts.<<name>>.quic = true;` which is responsible for activating the QUIC transport protocol.

Fixed.

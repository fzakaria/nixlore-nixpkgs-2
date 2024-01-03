From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 03 Jan 2024 21:19:29 +0000
Message-ID: <224881.rc1440964199@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1439913981@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1439913981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1440964199
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,53 @@
> +# pihole-FTL {#module-services-networking-pihole-ftl}
> +
> +*Upstream documentation*: <https://docs.pi-hole.net/ftldns/>
> +
> +pihole-FTL is a fork of [Dnsmasq](#module-services-networking-dnsmasq),

I think it's because I pulled the Dnsmasq manual changes out into #275902. The reference once exist until that PR is merged, I'll wait until that's done and apply your suggestions

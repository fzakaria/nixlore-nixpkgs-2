From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Wed, 15 Mar 2023 09:33:38 +0000
Message-ID: <219791.rc1136770246@nixpkgs.nixlore.dev>
In-Reply-To: <219791@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#discussion_r1136770246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -99,6 +99,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The [services.unifi-video.openFirewall](#opt-services.unifi-video.openFirewall) module option default value has been changed from `true` to `false`. You will need to explicitly set this option to `true`, or configure your firewall.
>  
> +- The [services.caddy.acmeCA](#opt-services.caddy.acmeCA) module option default value has been changed from `"https://acme-v02.api.letsencrypt.org/directory"` to the special value `null`, to use all of Caddy's default ACME CAs and enable Caddy's automatic issuer fallback feature by default, as recommended.

```suggestion
- The [services.caddy.acmeCA](#opt-services.caddy.acmeCA) option now default changed from `"https://acme-v02.api.letsencrypt.org/directory"` to `null`, to use all of Caddy's default ACME CAs and enable Caddy's automatic issuer fallback feature by default, as recommended by upstream.
```

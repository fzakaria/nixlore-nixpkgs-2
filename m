From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:41:04 +0000
Message-ID: <218545.rc1156552846@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156552846
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -63,6 +63,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [v2rayA](https://v2raya.org), a Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel. Available as [services.v2raya](options.html#opt-services.v2raya.enable).
>  
> +- [wstunnel](https://github.com/erebe/wstunnel), a proxy tunnelling arbitrary TCP or UDP traffic through a WebSocket connection. Instances may be configured via [services.wstunnel](options.html#opt-services.wstunnel).

`services.wstunnel` is not itself an option, so this link will not work. maybe?
```suggestion
- [wstunnel](https://github.com/erebe/wstunnel), a proxy tunnelling arbitrary TCP or UDP traffic through a WebSocket connection. Instances may be configured via [services.wstunnel.servers](options.html#opt-services.wstunnel.servers) and [services.wstunnel.clients](options.html#opt-services.wstunnel.clients).
```

if a module-level enable option appears that would also be  valid link target (instead of linking to client/server config options).

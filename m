From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Thu, 01 Sep 2022 14:36:44 +0000
Message-ID: <189277.rc960736495@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r960736495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -196,4 +198,7 @@ Use `configure.packages` instead.
>  
>  - The `nomad` package now defaults to 1.3, which no longer has a downgrade path to releases 1.2 or older.
>  
> +- The option `services.journald.enableHttpGateway` has been renamed to `services.journald.gateway.enable`, to accommodate for other gateway-related options.
> +
> +

```suggestion
```

We don't need this if we add an alias to the service.

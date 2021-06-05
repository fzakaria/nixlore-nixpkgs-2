From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] senpai: init at 2021-05-27
Date: Sat, 05 Jun 2021 14:24:19 +0000
Message-ID: <125794.rc645996876@nixpkgs.nixlore.dev>
In-Reply-To: <125794.patch.be367f89c06c@nixpkgs.nixlore.dev>
References: <125794@nixpkgs.nixlore.dev> <125794.patch.be367f89c06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125794#discussion_r645996876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/senpai/default.nix b/pkgs/applications/networking/irc/senpai/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    scdoc < doc/senpai.1.scd > doc/senpai.1
> +    scdoc < doc/senpai.5.scd > doc/senpai.5
> +    installManPage doc/senpai.1
> +    installManPage doc/senpai.5

```suggestion
    installManPage doc/senpai.*
```

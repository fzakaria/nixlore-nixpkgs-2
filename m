From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Wed, 21 Jul 2021 01:58:55 +0000
Message-ID: <117046.rc673605746@nixpkgs.nixlore.dev>
In-Reply-To: <117046.r711195705@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev> <117046.r711195705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#discussion_r673605746
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -85,6 +85,26 @@ in
> [...]
> +          join the options declared in this file into its config on startup. See
> +          <link xlink:href="https://docs.mattermost.com/administration/config-settings.html"/>
> +          for the formatting and available options.
> +
> +          Note that this merging will result in overwriting options which are
> +          set declaratively.
> +
> +          If <xref linkend="services.mattermost.mutableConfig">mutableConfig</xref>

```suggestion
          if <option>services.mattermost.mutableConfig"</option>
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-appservice-irc: init at 0.25.0
Date: Mon, 22 Feb 2021 17:20:13 +0000
Message-ID: <113988.rc580433814@nixpkgs.nixlore.dev>
In-Reply-To: <113988.patch.94ae01852bbf@nixpkgs.nixlore.dev>
References: <113988@nixpkgs.nixlore.dev> <113988.patch.94ae01852bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113988#discussion_r580433814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4910,6 +4910,8 @@ in
>  
>    matrix-synapse-plugins = recurseIntoAttrs matrix-synapse.plugins;
>  
> +  matrix-appservice-irc = callPackage ../servers/matrix-synapse/matrix-appservice-irc {};

```suggestion
  matrix-appservice-irc = callPackage ../servers/matrix-synapse/matrix-appservice-irc { };
```

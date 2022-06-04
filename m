From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 13:07:42 +0000
Message-ID: <162808.rc889529033@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889529033
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +    */
> +    settings = lib.mkOption {
> +      description = "Settings for schleuder.yml";
> +      type = settingsFormat.type;
> +      default = { };
> +    };
> +    listDefaults = lib.mkOption {
> +      description = "Default settings for lists (list-defaults.yml)";

```suggestion
      description = ''
        Your <filename>lists-default.yml</filename> as a Nix attribute set.
        
        Check the <link xlink:href="https://0xacab.org/schleuder/schleuder/-/blob/master/etc/list-defaults.yml">example configuration</link> for possible values.
      '';
```

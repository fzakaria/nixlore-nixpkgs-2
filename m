From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 13:00:22 +0000
Message-ID: <162808.rc889528245@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889528245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +      description = "Domains for which mail should be handled by Schleuder.";
> +      type = lib.types.listOf lib.types.str;
> +      default = [];
> +      example = ["securelists.example.com"];
> +      };
> +    */
> +    settings = lib.mkOption {
> +      description = "Settings for schleuder.yml";

```suggestion
      description = ''
        Your <filename>schleuder.yml</filename> as a Nix attribute set.
        
        Check the <link xlink:href="https://0xacab.org/schleuder/schleuder/blob/master/etc/schleuder.yml">example configuration</link> for possible values.
      ''
```
Users love clickable links!

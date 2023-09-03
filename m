From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 23:09:17 +0000
Message-ID: <253022.rc1314330939@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314322838@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314322838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314330939
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +      inherit (configFormat) type;
> +      default = { };
> +      description = mdDoc ''
> +        Configuration options for the Stalwart email server.
> +        See <https://stalw.art/docs/> for available options.
> +
> +        By default, the module is configured to store everything locally.
> +      '';

The default uses sqlite.
Only the VM test uses the static configuration ("in-memory").
For more specific examples, I think the wiki would be a better place.
The main documentation of Stalwart cannot be ignored either.

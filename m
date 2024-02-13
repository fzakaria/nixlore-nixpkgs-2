From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Feb 2024 16:53:40 +0000
Message-ID: <216245.c1941999739@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1941999739
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this when trying to update... do you have any suggestions?

```
error:
       … while calling the 'head' builtin

         at /nix/store/684dgr65n8li4pnfirls96jigyhvb9rq-source/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/684dgr65n8li4pnfirls96jigyhvb9rq-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'intune' missing

       at /nix/store/46qk653gj878vbxq6mvs3xfgghbxc8ki-source/nixos/modules/security/pam.nix:702:18:

          701|               || cfg.enableGnomeKeyring
          702|               || config.services.intune.enable
             |                  ^
          703|               || cfg.googleAuthenticator.enable

```

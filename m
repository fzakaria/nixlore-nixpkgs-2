From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:15:06 +0000
Message-ID: <133984.rc776109954@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc689042950@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc689042950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776109954
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +133,985 @@ in
> [...]
> +        };
> +        groups."sshsrht" = {};
> +      };
> +    })
> +  ]);
> +
> +  imports = [
> +    (import ./service.nix "builds" {

Hmm, you're definitely using an old version of this PR because it was fixed a while ago :]

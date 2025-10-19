From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 12:56:23 +0000
Message-ID: <158513.rc2443300312@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443300312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/default.nix b/nixos/modules/security/pwquality/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +        settings = lib.mkOption {
> +          description = ''
> +            Config options for libpwquality in PAM.
> +
> +            Inherits default value from [](#opt-security.pwquality.settings) and
> +            where you should likely configure things. Set values here if PAM
> +            config globally must differ from general libpwqualtiy use.

```suggestion
            config globally must differ from general libpwquality use.
```

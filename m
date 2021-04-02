From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Fri, 02 Apr 2021 15:52:13 +0000
Message-ID: <118228.rc606297995@nixpkgs.nixlore.dev>
In-Reply-To: <118228.r627060127@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev> <118228.r627060127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#discussion_r606297995
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/teck-programmer.nix b/nixos/modules/programs/teck-programmer.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +let
> +  cfg = config.programs.teck-programmer;
> +
> +in
> +{
> +  options.programs.teck-programmer = {
> +    enable = mkEnableOption "whether to enable programming the firmware of TECK keyboards";

```suggestion
    enable = mkEnableOption "user access to TECK keyboard firmware";
```

`mkEnableOption` generates descriptions that start with "Whether to enable".
https://github.com/NixOS/nixpkgs/blob/b45bd598dcdbc9db50876ee0b01408abf97bc404/lib/options.nix#L97

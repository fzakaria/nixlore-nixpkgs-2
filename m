From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Thu, 22 Dec 2022 03:33:54 +0000
Message-ID: <181013.rc1055055617@nixpkgs.nixlore.dev>
In-Reply-To: <181013.rc1055054708@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.rc1055054708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r1055055617
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,103 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "peroxide";
> +        ConfigurationDirectory = "peroxide";
> +        ConfigurationDirectoryMode = "0750";
> +        LogsDirectory = "peroxide";

Upstream [suggestion](https://github.com/ljanyst/peroxide/blob/master/install.sh):
```suggestion
        LogsDirectory = "peroxide";
        LogsDirectoryMode = "0750";
```

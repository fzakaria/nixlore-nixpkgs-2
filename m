From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 04 Jun 2022 16:27:10 +0000
Message-ID: <175197.rc889590550@nixpkgs.nixlore.dev>
In-Reply-To: <175197.patch.4cb1c832e4e8@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.patch.4cb1c832e4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r889590550
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35435,4 +35435,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  swaysettings = callPackage  ../tools/system/swaysettings { };

```suggestion
  swaysettings = callPackage  ../tapplications/misc/swaysettings { };
```

This is not a system tool.
This is an application, it should be in `../applications/misc`.

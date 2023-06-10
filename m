From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx: 0.pre+date=2021-10-09 -> unstable-2023-06-05
Date: Sat, 10 Jun 2023 15:58:39 +0000
Message-ID: <237058.rc1225438802@nixpkgs.nixlore.dev>
In-Reply-To: <237058.patch.cea366eb02ce@nixpkgs.nixlore.dev>
References: <237058@nixpkgs.nixlore.dev> <237058.patch.cea366eb02ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237058#discussion_r1225438802
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/ctx/default.nix b/pkgs/applications/terminal-emulators/ctx/default.nix
> @@ -1,42 +1,60 @@
> [...]
>  
>    configureScript = "./configure.sh";
>    configureFlags = lib.optional enableFb "--enable-fb";
> +  configurePlatforms = [];
>    dontAddPrefix = true;
> +  dontDisableStatic = true;
>  
>    hardeningDisable = [ "format" ];

Is this still needed?

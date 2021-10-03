From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Sun, 03 Oct 2021 10:31:47 +0000
Message-ID: <139988.rc720806713@nixpkgs.nixlore.dev>
In-Reply-To: <139988.patch.fadc277973df@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev> <139988.patch.fadc277973df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#discussion_r720806713
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -111,7 +112,7 @@ in
>      environment.systemPackages = [ pkgs.less ];
>  
>      environment.variables = {
> -      LESSKEY_SYSTEM = toString lessKey;
> +      LESSKEYIN_SYSTEM = toString lessKey;

Even better would be to wrap less to set that env var as a default for less and directly take effect on generation switches. It's not a requirement for this PR to be merged in.

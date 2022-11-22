From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 22 Nov 2022 22:20:34 +0000
Message-ID: <202408.rc1029873462@nixpkgs.nixlore.dev>
In-Reply-To: <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1029873462
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -100,6 +100,36 @@ let
>      eval -- "\$@"
>    '';
>  
> +  sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg:

```suggestion
  sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg:
```

Remove trailing whitespace to fix failing `editorconfig` check: https://github.com/NixOS/nixpkgs/actions/runs/3526803582/jobs/5915148177

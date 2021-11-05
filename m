From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:01:28 +0000
Message-ID: <144761.rc743834140@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743834140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -2,13 +2,55 @@
> [...]
> +run_dir =
> +shutdown = true
> +startup = true
> +
> +[NetworkInterfaces]
> +dhcp_command =
> +ip_forwarding = false
> +setup = false'';

```suggestion
    setup = false
  '';
```

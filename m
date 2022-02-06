From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:10:17 +0000
Message-ID: <158412.rc800246469@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -416,6 +424,7 @@ mapAliases ({
>    infiniband-diags = rdma-core; # added 2019-08-09
>    inotifyTools = inotify-tools;
>    inter-ui = inter; # added 2021-03-27
> +  iops = throw "iops was removed: upstream is gone"; # added 2022-02-06

```suggestion
  iops = throw "iops has been removed because upstream is gone"; # added 2022-02-06
```

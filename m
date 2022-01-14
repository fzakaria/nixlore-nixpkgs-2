From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Fri, 14 Jan 2022 20:10:05 +0000
Message-ID: <108400.rc785142338@nixpkgs.nixlore.dev>
In-Reply-To: <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
References: <108400@nixpkgs.nixlore.dev> <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400#discussion_r785142338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24484,6 +24484,8 @@ with pkgs;
>  
>    canto-daemon = callPackage ../applications/networking/feedreaders/canto-daemon { };
>  
> +  caprine-bin = callPackage ../applications/networking/instant-messengers/caprine-bin/default.nix { };

```suggestion
  caprine-bin = callPackage ../applications/networking/instant-messengers/caprine-bin { };
```

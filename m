From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4-0: remove
Date: Sat, 05 Mar 2022 14:17:05 +0000
Message-ID: <162881.rc820108843@nixpkgs.nixlore.dev>
In-Reply-To: <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
References: <162881@nixpkgs.nixlore.dev> <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162881#discussion_r820108843
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24674,11 +24674,11 @@ with pkgs;
>  
>    avrdudess = callPackage ../applications/misc/avrdudess { };
>  
> -  awesome-4-0 = callPackage ../applications/window-managers/awesome {
> +  awesome_4_0 = callPackage ../applications/window-managers/awesome {

```suggestion
  awesome = callPackage ../applications/window-managers/awesome {
```

From what I see in the commit history, `awesome_4_0` is just historical baggage that hasn't been cleaned up.
As there are no other versions of `awesome` we might as well straight up change it to `awesome`.

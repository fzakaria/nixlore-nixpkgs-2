From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 0.24.3 -> 0.24.4
Date: Sat, 17 Jul 2021 21:19:19 +0000
Message-ID: <130320.rc671744881@nixpkgs.nixlore.dev>
In-Reply-To: <130320.patch.6fc6e325e6fc@nixpkgs.nixlore.dev>
References: <130320@nixpkgs.nixlore.dev> <130320.patch.6fc6e325e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130320#discussion_r671744881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/firecracker/default.nix b/pkgs/applications/virtualization/firecracker/default.nix
> @@ -22,15 +22,15 @@ stdenv.mkDerivation {
> [...]
>    src = dlbin {
> -    x86_64-linux  = "sha256-i6NMVFoLm4hQJH7RnhfC0t+0DJCINoP5b/iCv9JyRdk=";
> -    aarch64-linux = "0m7xs12g97z1ipzaf7dgknf3azlah0p6bdr9i454azvzg955238b";
> +    x86_64-linux = "sha256-EKndfLdkxn+S+2ElAyQ+mKEo5XN6kqZLuLCsQf+fKuk=";
> +    aarch64-linux = "0zzr8x776aya6f6pw0dc0a6jxgbqv3f37p1vd8mmlsdv66c4kmfb";
>    };
>  
>    configurePhase = ":";

```suggestion
  dontConfigure = true;
```

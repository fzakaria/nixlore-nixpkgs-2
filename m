From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: 1.3.2 -> 1.3.3
Date: Tue, 30 May 2023 19:24:01 +0000
Message-ID: <234622.rc1210727679@nixpkgs.nixlore.dev>
In-Reply-To: <234622.patch.49efeb179d23@nixpkgs.nixlore.dev>
References: <234622@nixpkgs.nixlore.dev> <234622.patch.49efeb179d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234622#discussion_r1210727679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
> @@ -18,15 +18,15 @@
> [...]
>    pname = "obs-vkcapture";
> -  version = "1.3.2";
> +  version = "1.3.3";
>  
>    src = fetchFromGitHub {
>      owner = "nowrep";
>      repo = pname;
>      rev = "v${version}";

```suggestion
     rev = "v${finalAttrs.version}";
```

From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: 2020.10.111 -> 2022.4.127
Date: Mon, 29 Aug 2022 10:45:45 +0000
Message-ID: <177228.rc957167809@nixpkgs.nixlore.dev>
In-Reply-To: <177228.patch.a31f8cb26a59@nixpkgs.nixlore.dev>
References: <177228@nixpkgs.nixlore.dev> <177228.patch.a31f8cb26a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177228#discussion_r957167809
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -1,23 +1,19 @@
> [...]
>  
>    plat = {
>      aarch64-linux = "-arm64";
>      armv7l-linux = "-armv7l";
> -    i386-linux = "-i386";
> -    i686-linux = "-i386";
>      x86_64-linux = "";
>    }.${stdenv.hostPlatform.system};

```suggestion
  }.${stdenvNoCC.hostPlatform.system};
```

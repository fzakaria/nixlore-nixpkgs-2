From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: 1.1.0 -> 1.2.0
Date: Thu, 20 Jan 2022 01:53:06 +0000
Message-ID: <155711.rc788287816@nixpkgs.nixlore.dev>
In-Reply-To: <155711.patch.0f1f5f50df33@nixpkgs.nixlore.dev>
References: <155711@nixpkgs.nixlore.dev> <155711.patch.0f1f5f50df33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155711#discussion_r788287816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
> @@ -1,59 +1,71 @@
> [...]
> +    protobuf
>      xz
> -    libctemplate
> -    libmaxminddb
> +    zlib
>    ];
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```

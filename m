From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Thu, 29 Dec 2022 01:29:37 +0000
Message-ID: <205954.rc1058681030@nixpkgs.nixlore.dev>
In-Reply-To: <205954.rc1057982282@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.rc1057982282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1058681030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -3,47 +3,56 @@
> [...]
> +    qtlocation
>      qtwebchannel
>      qtwebengine
>      qtwebsockets
> -    wayland
> -  ];
> +    qtserialport
> +  ]) ++ (with python37Packages; [

We should definitely try that. Python 3.7 is EOL and it will probably fall apart eventually.

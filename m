From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostie: init at 0.2.1
Date: Fri, 30 Dec 2022 23:14:00 +0000
Message-ID: <208375.rc1059544559@nixpkgs.nixlore.dev>
In-Reply-To: <208375.patch.c653df755957@nixpkgs.nixlore.dev>
References: <208375@nixpkgs.nixlore.dev> <208375.patch.c653df755957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208375#discussion_r1059544559
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ghostie/default.nix b/pkgs/tools/misc/ghostie/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  # 4 out of 5 tests are notification tests which do not work in nix builds
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Github notifications in your terminal";
> +    homepage = "https://github.com/attriaayush/ghostie";

```suggestion
    homepage = "https://github.com/attriaayush/ghostie";
    changelog = "https://github.com/attriaayush/ghostie/releases/tag/v${version}";
```

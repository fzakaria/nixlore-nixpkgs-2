From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 12:48:30 +0000
Message-ID: <207534.rc1058325932@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058325932
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    "-DMIR_PLATFORM='gbm-kms;eglstream-kms;x11;wayland'"
> +    # Tests depend on package wlcs which is not yet packaged
> +    "-DMIR_ENABLE_TESTS=OFF"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Compositor and display server used by Canonical";
> +    homepage = "https://github.com/MirServer/mir";

Should prolly be their actual homepage.

```suggestion
    homepage = "https://mir-server.io/";
```

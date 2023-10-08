From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 18:44:25 +0000
Message-ID: <259629.rc1349759762@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349759762
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/smuview/default.nix b/pkgs/applications/science/electronics/smuview/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    bluez
> +    util-linux
> +    libselinux
> +    libsepol
> +  ];
> +
> +  meta = with lib; {
> +    description = "SmuView is a GUI for sigrok that supports power supplies, electronic loads and all sorts of measurement devices like multimeters, LCR meters and so on";

```suggestion
    description = "A Qt based source measure unit GUI for sigrok";
    longDescription = "SmuView is a GUI for sigrok that supports power supplies, electronic loads and all sorts of measurement devices like multimeters, LCR meters and so on.";
```

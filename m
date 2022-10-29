From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Sat, 29 Oct 2022 00:15:31 +0000
Message-ID: <196855.rc1008590192@nixpkgs.nixlore.dev>
In-Reply-To: <196855.patch.2e9c023d0b56@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.patch.2e9c023d0b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1008590192
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pkg-config
> +    python3
> +    shaderc
> +    vulkan-headers
> +  ];
> +
> +  meta = with lib; {
> +    description = "A real-time rendering framework, with a focus on distributed computing, scalability, portability and low latency.";

```suggestion
    description = "A real-time rendering framework, with a focus on distributed computing, scalability, portability and low latency";
```

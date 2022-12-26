From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netmaker: init at 0.17.1
Date: Mon, 26 Dec 2022 21:06:20 +0000
Message-ID: <207802.rc1057344712@nixpkgs.nixlore.dev>
In-Reply-To: <207802.patch.d328e92f3d51@nixpkgs.nixlore.dev>
References: <207802@nixpkgs.nixlore.dev> <207802.patch.d328e92f3d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207802#discussion_r1057344712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [pkg-config];
> +
> +  meta = with lib; {
> +    description = "WireGuard automation from homelab to enterprise";
> +    homepage = "https://netmaker.io";
> +    changelog = "https://github.com/${src.owner}/${src.repo}/-/releases/v${version}";

```suggestion
    changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
```

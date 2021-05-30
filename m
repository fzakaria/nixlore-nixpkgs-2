From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 18:23:46 +0000
Message-ID: <123287.rc642111218@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642111218
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    libX11
> +  ];
> +
> +  meta = with lib; {
> +    description = "Patched Xserver that bridges connections to Arcan";
> +    longDescription = "";
> +    homepage = "https://github.com/letoram/${pname}";
> +    changelog = "https://github.com/letoram/${pname}/releases/tag/${version}";

If you are using the master branch and not a tagged one, then the changelog should point out to the master branch, not to a particular version.

However, master branches have no consolidated changelog. Just erase this line.

```suggestion
```

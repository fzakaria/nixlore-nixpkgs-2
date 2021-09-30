From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tp-auto-kbbl: init at 0.1.5
Date: Thu, 30 Sep 2021 14:57:43 +0000
Message-ID: <140045.rc719494310@nixpkgs.nixlore.dev>
In-Reply-To: <140045.patch.f0d1af9bd48a@nixpkgs.nixlore.dev>
References: <140045@nixpkgs.nixlore.dev> <140045.patch.f0d1af9bd48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140045#discussion_r719494310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tp-auto-kbbl/default.nix b/pkgs/tools/system/tp-auto-kbbl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +  cargoSha256 = "0m1gcvshbd9cfb0v6f86kbcfjxb4p9cxynmxgi4nxkhaszfyf56c";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus libevdev openssl ];
> +
> +  meta = with lib; {
> +    description = " Auto toggle keyboard back-lighting on Thinkpads (and maybe other laptops) for Linux.";

```suggestion
    description = "Auto toggle keyboard back-lighting on Thinkpads (and maybe other laptops) for Linux";
```

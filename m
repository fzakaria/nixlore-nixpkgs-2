From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Sun, 05 Mar 2023 16:31:07 +0000
Message-ID: <217402.rc1125696168@nixpkgs.nixlore.dev>
In-Reply-To: <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1125696168
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      inherit pname version;
> +    };
> +  in ''
> +    ln -s ${setup} setup.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Active window border replacement for window managers.";

```suggestion
    description = "Active window border replacement for window managers";
```

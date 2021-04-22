From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-touchpad: init at 1.0.1
Date: Thu, 22 Apr 2021 02:17:29 +0000
Message-ID: <120127.rc618033634@nixpkgs.nixlore.dev>
In-Reply-To: <120127.patch.f96a6606d6c2@nixpkgs.nixlore.dev>
References: <120127@nixpkgs.nixlore.dev> <120127.patch.f96a6606d6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120127#discussion_r618033634
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/remote-touchpad/default.nix b/pkgs/tools/inputmethods/remote-touchpad/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  vendorSha256 = "0q1qk5g7kqpcci5fgamvxa8989jglv69kwg5rvkphbnx1bzlivrl";
> +
> +  meta = with lib; {
> +    description = "Control mouse and keyboard from the webbrowser of a smartphone.";
> +    homepage = "https://github.com/unrud/${pname}";
> +    license = licenses.gpl3Plus;
> +  };

```suggestion
    platforms = platforms.linux;
  };
```
Upstream doesn't appear to have OSX bindings available.

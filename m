From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlcs: init at 1.4.0
Date: Sat, 31 Dec 2022 13:49:01 +0000
Message-ID: <208498.rc1059646807@nixpkgs.nixlore.dev>
In-Reply-To: <208498.patch.d005961e2372@nixpkgs.nixlore.dev>
References: <208498@nixpkgs.nixlore.dev> <208498.patch.d005961e2372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208498#discussion_r1059646807
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wlcs/default.nix b/pkgs/development/tools/wlcs/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      easier to poke around in compositor internals, and standard debugging tools can follow control flow from the test
> +      client to the compositor and back again.
> +    '';
> +    homepage = "https://github.com/MirServer/wlcs";
> +    changelog = "https://github.com/MirServer/wlcs/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.linux;

Just a suggestion:

```suggestion
    inherit (wayland.meta) platforms;
```

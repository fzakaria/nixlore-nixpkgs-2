From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rconc: init at 0.1.4
Date: Sat, 22 Oct 2022 03:37:16 +0000
Message-ID: <197113.rc1002321296@nixpkgs.nixlore.dev>
In-Reply-To: <197113.patch.d1e1c91a13fe@nixpkgs.nixlore.dev>
References: <197113@nixpkgs.nixlore.dev> <197113.patch.d1e1c91a13fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197113#discussion_r1002321296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rconc/default.nix b/pkgs/tools/networking/rconc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoSha256 = "sha256-rSN/wm52ZhJ8JUEUC51Xv5eIpwvOR3LvTdFjGl64VVk=";
> +
> +  meta = with lib; {
> +    description = "Simple cross-platform RCON client written in rust";
> +    homepage = "https://github.com/klemens/rconc";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;

Not all platforms have a Rust toolchain. You can just ignore the attribute here, it will be filled automagically by buildRustPackage.

```suggestion
```

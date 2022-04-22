From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Fri, 22 Apr 2022 23:56:10 +0000
Message-ID: <169802.rc856673256@nixpkgs.nixlore.dev>
In-Reply-To: <169802.patch.811f95f000d9@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev> <169802.patch.811f95f000d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#discussion_r856673256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1944,6 +1944,31 @@ buildLuarocksPackage {
> [...]
> +
> +  disabled = with lua; (luaOlder "5.1") || (luaAtLeast "5.5");
> +  propagatedBuildInputs = [ lua ];
> +
> +  meta = {
> +    homepage = "https://www.zash.se/luaunbound.html";
> +    description = "A binding to libunbound";
> +    license.fullName = "MIT";

Why is luamodules not using lib.licenses?

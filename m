From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Tue, 03 May 2022 08:56:44 +0000
Message-ID: <169802.rc863587984@nixpkgs.nixlore.dev>
In-Reply-To: <169802.rc856673256@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev> <169802.rc856673256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#discussion_r863587984
X-GitHub-Login: teto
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

licences are copied from the rockspec which uses freeform strings

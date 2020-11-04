From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Wed, 04 Nov 2020 00:07:03 +0000
Message-ID: <102664.rc517026647@nixpkgs.nixlore.dev>
In-Reply-To: <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev> <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#discussion_r517026647
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-language-server/default.nix b/pkgs/development/tools/vala-language-server/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, jsonrpc-glib
> +, vala
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vala-language-server";
> +  version = "0.48.1";
> +  src = fetchFromGitHub {

can you add whitespace here 
```suggestion

  src = fetchFromGitHub {
```

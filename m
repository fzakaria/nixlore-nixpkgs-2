From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensbi: init at 1.0
Date: Mon, 10 Jan 2022 14:59:13 +0000
Message-ID: <154241.rc781266947@nixpkgs.nixlore.dev>
In-Reply-To: <154241.patch.5d48d8158662@nixpkgs.nixlore.dev>
References: <154241@nixpkgs.nixlore.dev> <154241.patch.5d48d8158662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154241#discussion_r781266947
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opensbi/default.nix b/pkgs/misc/opensbi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "opensbi";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "riscv";

`owner = "riscv-software-src"`

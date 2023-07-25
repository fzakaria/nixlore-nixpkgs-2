From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: init at 0.14.91
Date: Tue, 25 Jul 2023 12:25:10 +0000
Message-ID: <245149.rc1273452924@nixpkgs.nixlore.dev>
In-Reply-To: <245149.rc1273288110@nixpkgs.nixlore.dev>
References: <245149@nixpkgs.nixlore.dev> <245149.rc1273288110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245149#discussion_r1273452924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "planner";
> +  version = "0.14.91";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.gnome.org/World/${pname}/-/archive/${version}/${pname}-${version}.tar.bz2";
> +    sha256 = "1hd2adm6sg0dqwv32ykw4xv3q7x4hhjckxcx8p55amvvsy3jacy5";

`nix hash to-sri sha256:<old format here>`

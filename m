From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: init at 2.0.3-543
Date: Thu, 29 Dec 2022 14:34:15 +0000
Message-ID: <208086.rc1058986452@nixpkgs.nixlore.dev>
In-Reply-To: <208086.rc1058723855@nixpkgs.nixlore.dev>
References: <208086@nixpkgs.nixlore.dev> <208086.rc1058723855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208086#discussion_r1058986452
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  mirror = "https://dldir1.qq.com/qqfile/qq/QQNT/50eed662";
> +in stdenv.mkDerivation rec {
> +
> +  pname = "qq";
> +  version = "2.0.3-543";
> +
> +  src = fetchurl {
> +    url = "${mirror}/QQ-v${version}_x64.deb";

No, I said what this mirror string is doing here. This is not as if it is a changing target.

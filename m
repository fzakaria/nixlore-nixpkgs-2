From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdlv: init at 1.8.0
Date: Sun, 25 Sep 2022 16:53:14 +0000
Message-ID: <182899.rc979431327@nixpkgs.nixlore.dev>
In-Reply-To: <182899.rc978876974@nixpkgs.nixlore.dev>
References: <182899@nixpkgs.nixlore.dev> <182899.rc978876974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182899#discussion_r979431327
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdlv/default.nix b/pkgs/development/tools/gdlv/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gdlv";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aarzilli";
> +    repo = "${pname}";

going with the latter, thanks for the review!

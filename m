From: "nphilou" <nphilou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.watermark: init at 2.2.0
Date: Sat, 06 Nov 2021 19:25:42 +0000
Message-ID: <144892.rc744159839@nixpkgs.nixlore.dev>
In-Reply-To: <144892.rc744150912@nixpkgs.nixlore.dev>
References: <144892@nixpkgs.nixlore.dev> <144892.rc744150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144892#discussion_r744159839
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "watermark";
> +  version = "2.2.0";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "rasbt";
> +    repo = pname;
> +    rev = "d3553b68dd30ac5b0951a6fae6083236e4c7f3bd";

Inattention mostly, I will remember it next time, thank you for pointing it out.

From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openring: init at f13edb5d
Date: Sat, 03 Apr 2021 17:46:09 +0000
Message-ID: <118414.rc606690926@nixpkgs.nixlore.dev>
In-Reply-To: <118414.rc606690530@nixpkgs.nixlore.dev>
References: <118414@nixpkgs.nixlore.dev> <118414.rc606690530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118414#discussion_r606690926
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openring/default.nix b/pkgs/applications/misc/openring/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "f13edb5dfd882ce608d61cf6b6740650ce9d84a3";
> +    sha256 = "sha256-Z65V77JZ9jCzBg7T2+d5Agxxd+MV2R7nYcLedYP5eOE=";
> +  };
> +
> +  vendorSha256 = "sha256-BbBTmkGyLrIWphXC+dBaHaVzHuXRZ+4N/Jt2k3nF7Z4=";
> +
> +  doCheck = false;

Two reasons, (1) I copied from a different package that had this set to false, and (2) there aren't any tests in the upstream package.

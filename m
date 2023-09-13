From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Wed, 13 Sep 2023 21:23:26 +0000
Message-ID: <254714.rc1325091318@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1324284660@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1324284660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1325091318
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    else linux64Sha256;
> +
> +  src = fetchurl {
> +    url = "https://www.qhyccd.com/file/repository/publish/SDK/${strippedVersion}/sdk_${archSuffix}_${version}.tgz";
> +    sha256 = archSha256;
> +  };
> +
> +  buildInput = [makeWrapper];

i'll try to remove it and see.

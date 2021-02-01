From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwanalyzer: init at 1.4.3
Date: Mon, 01 Feb 2021 13:50:32 +0000
Message-ID: <109842.rc567839108@nixpkgs.nixlore.dev>
In-Reply-To: <109842.rc566131857@nixpkgs.nixlore.dev>
References: <109842@nixpkgs.nixlore.dev> <109842.rc566131857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109842#discussion_r567839108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fwanalyzer/default.nix b/pkgs/tools/filesystems/fwanalyzer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    e2tools
> +    mtools
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/bin/test

If I don't build the not needed child package in the first place then I have not to remove it later.

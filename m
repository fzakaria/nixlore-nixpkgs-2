From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Thu, 21 Mar 2024 05:54:44 +0000
Message-ID: <254839.rc1533283754@nixpkgs.nixlore.dev>
In-Reply-To: <254839.rc1503266960@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.rc1503266960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1533283754
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-2rrm8ejuDR1yjj5qpmKLYMniuirTQEtMTd0pUGkgEhU=";
> +  };
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/quiet-${version} $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {

Although I don't feel this change necessary, it has been done to move this Pull Request forward in: https://github.com/NixOS/nixpkgs/pull/254839/commits/54b9192bc1baf399bd0bf63e2a51a34fb1ad6a59

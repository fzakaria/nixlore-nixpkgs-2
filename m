From: "septem9er" <septem9er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinstaller-hooks-contrib: init at 2023.1
Date: Thu, 06 Apr 2023 19:19:46 +0000
Message-ID: <224865.rc1160168250@nixpkgs.nixlore.dev>
In-Reply-To: <224865.rc1160136451@nixpkgs.nixlore.dev>
References: <224865@nixpkgs.nixlore.dev> <224865.rc1160136451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224865#discussion_r1160168250
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "ab56c192e7cd4472ff6b840cda4fc42bceccc7fb4234f064fc834a3248c0afdd";
> +  };
> +
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "PyInstaller communit hooks";

Will do when I am home and able to squash the commits for this change.

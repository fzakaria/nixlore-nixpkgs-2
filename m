From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Thu, 09 Mar 2023 05:09:26 +0000
Message-ID: <206817.rc1130445638@nixpkgs.nixlore.dev>
In-Reply-To: <206817.rc1081438466@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.rc1081438466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1130445638
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      pname = "gephgui";
> +      inherit version src;
> +
> +      sourceRoot = "source/gephgui-wry/gephgui";
> +
> +      postPatch = ''
> +        rm package-lock.json
> +        ln -s ${./package-lock.json} ./package-lock.json

They removed the lock file in 4.7.8 so I have to generate one again.

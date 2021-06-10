From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfang: init at 2.5
Date: Thu, 10 Jun 2021 06:37:50 +0000
Message-ID: <126371.rc648890286@nixpkgs.nixlore.dev>
In-Reply-To: <126371.patch.9c885c9091e7@nixpkgs.nixlore.dev>
References: <126371@nixpkgs.nixlore.dev> <126371.patch.9c885c9091e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126371#discussion_r648890286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redfang/default.nix b/pkgs/tools/networking/redfang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    group = "kalilinux";
> +    owner = "packages";
> +    repo = pname;
> +    rev = "upstream/${version}";
> +    sha256 = "sha256-dF9QmBckyHAZ+JbLr0jTmp0eMu947unJqjrTMsJAfIE=";
> +  };
> +
> +  patches = [ ./makefile-install.diff ];

Can you try to push that upstream?

I doubt that there will be a new release but other distributions may need the patch as well.

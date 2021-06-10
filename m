From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfang: init at 2.5
Date: Thu, 10 Jun 2021 07:06:24 +0000
Message-ID: <126371.rc648906963@nixpkgs.nixlore.dev>
In-Reply-To: <126371.rc648890286@nixpkgs.nixlore.dev>
References: <126371@nixpkgs.nixlore.dev> <126371.rc648890286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126371#discussion_r648906963
X-GitHub-Login: moni-dz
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

Submitted a merge request here: https://gitlab.com/kalilinux/packages/redfang/-/merge_requests/1

From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: init at 0.4.9
Date: Sun, 23 Jan 2022 04:01:34 +0000
Message-ID: <154732.rc790218032@nixpkgs.nixlore.dev>
In-Reply-To: <154732.rc790213438@nixpkgs.nixlore.dev>
References: <154732@nixpkgs.nixlore.dev> <154732.rc790213438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154732#discussion_r790218032
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    format = "flit";
> +    propagatedBuildInputs = [
> +      fire
> +      tqdm
> +      intelhex
> +      libusb1
> +    ];
> +  };

Can I add 2 packages in 1 commit? or should create 2 `init at x.y.z` commits?

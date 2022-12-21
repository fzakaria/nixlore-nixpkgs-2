From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.screed: init at 1.1.1
Date: Wed, 21 Dec 2022 17:03:02 +0000
Message-ID: <205878.rc1054624992@nixpkgs.nixlore.dev>
In-Reply-To: <205878.rc1054610455@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev> <205878.rc1054610455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878#discussion_r1054624992
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "Test_fa_shell_command"
> +    "Test_fq_shell_command"
> +  ];
> +
> +  propagatedBuildInputs = [ bz2file ];
> +
> +  meta = with lib; {
> +    description = "a simple read-only sequence database, designed for short reads";

done!

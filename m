From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: fix build of bunnyfetch
Date: Wed, 23 Jun 2021 17:46:29 +0000
Message-ID: <127936.rc657330608@nixpkgs.nixlore.dev>
In-Reply-To: <127936.rc657329605@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev> <127936.rc657329605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936#discussion_r657330608
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -    repo = pname;
> -    rev = "7bcc45fb590b37f410e60af893e679eb0729ecb1";
> -    sha256 = "1lgqrwmxdxd1d99rr0akydfwcsbcmz75fkbq9zrl842rksnp5q3r";
> -  };
> +    src = fetchFromGitHub {
> +      owner = "Rosettea";
> +      repo = "bunnyfetch";
> +      rev = "${version}";

Also, you should probably undo the noise caused by whatever formatter was used for the file, the indents were fine as they were.

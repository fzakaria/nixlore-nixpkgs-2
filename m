From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshs init at 3.2.0
Date: Sun, 10 Jul 2022 21:53:50 +0000
Message-ID: <180959.rc917451252@nixpkgs.nixlore.dev>
In-Reply-To: <180959.rc917450733@nixpkgs.nixlore.dev>
References: <180959@nixpkgs.nixlore.dev> <180959.rc917450733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180959#discussion_r917451252
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sshs/default.nix b/pkgs/development/tools/sshs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "D9doNVb2sTnzM8tF8cSJbIoaIYjGurkUHEyhcE3OqQg=";
> +  };
> +
> +  vendorSha256 = "QWFz85bOrTnPGum5atccB5hKeATlZvDAt32by+DO/Fo=";
> +
> +  ldflags = [ "-w -s -X github.com/quantumsheep/sshs/cmd.Version=${version}" ];

apologies, resolved in [190a8c3](https://github.com/NixOS/nixpkgs/commit/190a8c326c5c7ce8bc8d28d4909a2f5e86d49fda)

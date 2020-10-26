From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostctl: init at 1.0.14
Date: Mon, 26 Oct 2020 21:22:49 +0000
Message-ID: <100048.rc512276844@nixpkgs.nixlore.dev>
In-Reply-To: <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
References: <100048@nixpkgs.nixlore.dev> <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100048#discussion_r512276844
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hostctl/default.nix b/pkgs/tools/system/hostctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "02bjii97l4fy43v2rb93m9b0ad8y6mjvbvp4sz6a5n0w9dm1z1q9";
> +  };
> +
> +  vendorSha256 = "1lqk3cda0frqp2vwkqa4b3xkdw814wgkbr7g9r2mwxn85fpdcq5c";
> +
> +  doCheck = false;

Why? If there is a good reason to disable the tests please explain it in a comment.

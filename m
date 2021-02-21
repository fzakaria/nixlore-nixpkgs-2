From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Sun, 21 Feb 2021 08:09:58 +0000
Message-ID: <112004.rc579769086@nixpkgs.nixlore.dev>
In-Reply-To: <112004.rc578069964@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev> <112004.rc578069964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#discussion_r579769086
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "tremor-runtime";
> +    rev = "v${version}";
> +    sha256 = "1z1khxfdj2j0xf7dp0x2cd9kl6r4qicp7kc4p4sdky2yib66512y";
> +  };
> +
> +  cargoSha256 = "sha256-rN/d6BL2d0D0ichQR6v0543Bh/Y2ktz8ExMH50M8B8c=";
> +
> +  nativeBuildInputs = [ cmake pkg-config clang gcc installShellFiles ];

Hmmm. You're right. I just tried it out https://github.com/humancalico/build/runs/1945079089 and it works. I'll make the changes right away

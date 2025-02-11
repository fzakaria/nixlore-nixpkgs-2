From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Tue, 11 Feb 2025 17:44:35 +0000
Message-ID: <247799.rc1951310227@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1950894285@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1950894285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1951310227
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "readexe";
> +    rev = "v${version}";
> +    hash = "sha256-CT1EZQ3t7+5onmcUz5yGxDI24dyelUwYZFcL8YWZgPw=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {

Not a blocker but may be changed [treewide](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+treewide+%22remove+with+lib%22) later. See https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242 for reasoning

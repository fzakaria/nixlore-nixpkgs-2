From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sun, 04 Dec 2022 15:59:33 +0000
Message-ID: <203916.rc1038993045@nixpkgs.nixlore.dev>
In-Reply-To: <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1038993045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openwall";
> +    repo = pname;
> +    rev = "070cf4aa784de13c52788ac22ff611d7cbca0854";
> +    sha256 = "sha256-Sp5u7iTEZZnAqKQXoPO8eWpSkZeBzQqZI82wRQmgU9A=";
> +  };
> +
> +  outputs = [ "out" "bin" "dev" "man" ];

What goes inside each of this directories? Usually `out` is used to be one of `bin` or `lib`.

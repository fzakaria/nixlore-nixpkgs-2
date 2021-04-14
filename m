From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todofi.sh: init at 1.0.0
Date: Wed, 14 Apr 2021 07:36:05 +0000
Message-ID: <119334.rc613008021@nixpkgs.nixlore.dev>
In-Reply-To: <119334.rc612833396@nixpkgs.nixlore.dev>
References: <119334@nixpkgs.nixlore.dev> <119334.rc612833396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119334#discussion_r613008021
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todofi.sh/default.nix b/pkgs/applications/office/todofi.sh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "hugokernel";
> +    repo = "todofi.sh";
> +    rev = "v${version}";
> +    sha256 = "1gmy5inlghycsxiwnyyjyv81jn2fmfk3s9x78kcgyf7khzb5kwvj";
> +  };
> +
> +  installPhase = ''
> +    install -Dm 755 todofi.sh -t $out/bin

done in 'fixupPhase' could you take a look?

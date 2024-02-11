From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Sun, 11 Feb 2024 20:59:25 +0000
Message-ID: <235918.rc1485663572@nixpkgs.nixlore.dev>
In-Reply-To: <235918.rc1216789806@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev> <235918.rc1216789806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1485663572
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-pw/default.nix b/pkgs/applications/version-management/git-pw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytest
> +    pytest-cov
> +    git
> +  ];
> +
> +  pythonImportsCheck = [ "git_pw" ];

I went for `testVersion` as there was no conclusion here, alas.

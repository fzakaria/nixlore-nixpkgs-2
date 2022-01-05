From: "mtesseract" <mtesseract@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Wed, 05 Jan 2022 10:12:12 +0000
Message-ID: <149873.rc778698001@nixpkgs.nixlore.dev>
In-Reply-To: <149873.rc778009646@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev> <149873.rc778009646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#discussion_r778698001
X-GitHub-Login: mtesseract
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  passthru.tests.version = testVersion {
> +    package = kube-linter;
> +    command = "kube-linter version";
> +  };
> +
> +  runVend = false;

removed

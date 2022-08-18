From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lizard: init at 1.17.10
Date: Thu, 18 Aug 2022 14:44:28 +0000
Message-ID: <187155.rc949236266@nixpkgs.nixlore.dev>
In-Reply-To: <187155.rc948760856@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev> <187155.rc948760856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155#discussion_r949236266
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "lizard"
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "A code analyzer without caring the C/C++ header files. It works with Java, C/C++, JavaScript, Python, Ruby, Swift, Objective C. Metrics includes cyclomatic complexity number etc";

makes sense! I'll change it

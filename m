From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.repeated-test: init at 2.3.1
Date: Mon, 21 Nov 2022 01:25:11 +0000
Message-ID: <201459.rc1027396169@nixpkgs.nixlore.dev>
In-Reply-To: <201459.patch.056796ea9bd8@nixpkgs.nixlore.dev>
References: <201459@nixpkgs.nixlore.dev> <201459.patch.056796ea9bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201459#discussion_r1027396169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/repeated-test/default.nix b/pkgs/development/python-modules/repeated-test/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "repeated_test"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Unittest-compatible framework for repeating a test function over many fixtures";
> +    homepage = "https://github.com/epsy/repeated_test";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

We shouldn't add more packages that are immediately maintainerless

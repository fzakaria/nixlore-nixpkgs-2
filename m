From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] typst-fmt: init at unstable-2023-04-16
Date: Thu, 20 Apr 2023 01:08:25 +0000
Message-ID: <226469.rc1171982211@nixpkgs.nixlore.dev>
In-Reply-To: <226469.r1393067368@nixpkgs.nixlore.dev>
References: <226469@nixpkgs.nixlore.dev> <226469.r1393067368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226469#discussion_r1171982211
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst-fmt/default.nix b/pkgs/tools/typesetting/typst-fmt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "--skip=rules::tests_typst_format::test_eof"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "astrale-sharp";
> +    repo = pname;
> +    rev = "9ed1fd1656f8e776b6c8d9d326c488f5ba1091eb";
> +    sha256 = "sha256-kNI1J/ARZT0QZtx6lo4UYU2uVXw1ALftrhGzp6lgHhM=";

```suggestion
    hash = "sha256-kNI1J/ARZT0QZtx6lo4UYU2uVXw1ALftrhGzp6lgHhM=";
```

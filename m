From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lizard: init at 1.17.10
Date: Thu, 18 Aug 2022 07:43:20 +0000
Message-ID: <187155.rc948760856@nixpkgs.nixlore.dev>
In-Reply-To: <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev> <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155#discussion_r948760856
X-GitHub-Login: fabaff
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

```suggestion
    description =
      "Code analyzer without caring the C/C++ header files";
```

The extended content could go into `longDescription`.

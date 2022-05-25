From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: additional Python packages in test driver
Date: Wed, 25 May 2022 17:25:45 +0000
Message-ID: <174441.rc881925731@nixpkgs.nixlore.dev>
In-Reply-To: <174441.patch.a99736e399c6@nixpkgs.nixlore.dev>
References: <174441@nixpkgs.nixlore.dev> <174441.patch.a99736e399c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174441#discussion_r881925731
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -52,12 +52,13 @@ rec {
>      , skipLint ? false
>      , passthru ? {}
>      , interactive ? false
> +    , withAdditionalPythonPackages ? (_ :[])

I plan to simplify such wiring with the module system. Let's get your change in first.

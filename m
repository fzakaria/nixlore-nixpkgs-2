From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 21 Aug 2023 15:12:50 +0000
Message-ID: <250020.rc1300258816@nixpkgs.nixlore.dev>
In-Reply-To: <250020.r1587241824@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.r1587241824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1300258816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Decentralized and portable C/C++ package manager";
> +    homepage = "https://conan.io";
> +    changelog = "https://github.com/conan-io/conan/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kuznetsss ];

You have to add yourself to the maintainer list in a separate commit.

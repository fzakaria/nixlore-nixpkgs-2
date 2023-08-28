From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Mon, 28 Aug 2023 11:43:39 +0000
Message-ID: <251825.rc1307317741@nixpkgs.nixlore.dev>
In-Reply-To: <251825@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#discussion_r1307317741
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/modern-cpp-kafka/default.nix b/pkgs/development/libraries/modern-cpp-kafka/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7hkwM1YbveQpDRqwMZ3MXM88LTwlAT7uB8NL0t409To=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-avoid-overwriting-library-paths.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/morganstanley/modern-cpp-kafka/pull/221.patch";

Can you use the url `https://github.com/morganstanley/modern-cpp-kafka/pull/221.patch`, which redirects to this url? That way it will still work if GitHub decides to redirect to a different one.

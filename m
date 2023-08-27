From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Sun, 27 Aug 2023 20:07:16 +0000
Message-ID: <251825.rc1306715390@nixpkgs.nixlore.dev>
In-Reply-To: <251825.r1597182612@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev> <251825.r1597182612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#discussion_r1306715390
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/modern-cpp-kafka/default.nix b/pkgs/development/libraries/modern-cpp-kafka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    # owner = "morganstanley";
> +    # rev = version;
> +    # hash = "sha256-7hkwM1YbveQpDRqwMZ3MXM88LTwlAT7uB8NL0t409To=";
> +    #
> +    # Patch build to avoid overwriting include path
> +    # PR: https://github.com/morganstanley/modern-cpp-kafka/pull/221
> +    owner = "ditsuke";
> +    rev = "build/avoid-overwriting-include-path";

Can you use the upstream version of this project anyway and add your patches via the `patches` ? Or, since your PR is still very young, maybe just wait a bit and see if they accept it.

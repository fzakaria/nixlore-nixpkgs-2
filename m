From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-epub: init at unstable-2022-12-25
Date: Thu, 02 Feb 2023 01:29:29 +0000
Message-ID: <213853.rc1093920228@nixpkgs.nixlore.dev>
In-Reply-To: <213853.rc1092788595@nixpkgs.nixlore.dev>
References: <213853@nixpkgs.nixlore.dev> <213853.rc1092788595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213853#discussion_r1093920228
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    bzip2
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    CoreServices
> +  ];
> +
> +  passthru = {
> +    tests = {
> +      inherit nix;

i had read it almost the end, but was confused. thanks for clarifying!

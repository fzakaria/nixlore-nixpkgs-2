From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girouette: init at 0.7.4
Date: Sun, 01 Oct 2023 14:10:52 +0000
Message-ID: <258411.rc1342142010@nixpkgs.nixlore.dev>
In-Reply-To: <258411.rc1342141655@nixpkgs.nixlore.dev>
References: <258411@nixpkgs.nixlore.dev> <258411.rc1342141655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258411#discussion_r1342142010
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/girouette/default.nix b/pkgs/applications/misc/girouette/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Show the weather in the terminal, in style";
> +    homepage = "https://github.com/gourlaysama/girouette";
> +    changelog = "https://github.com/gourlaysama/girouette/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ ];

https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages

> Maintainers must be set. This can be the package submitter or a community member that accepts taking up maintainership of the package.

(if you don't wanna I like rust packages and would gladly take this)

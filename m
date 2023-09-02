From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Sat, 02 Sep 2023 00:37:23 +0000
Message-ID: <252418.rc1313661097@nixpkgs.nixlore.dev>
In-Reply-To: <252418.patch.8c92958e7551@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev> <252418.patch.8c92958e7551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#discussion_r1313661097
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo-rs/default.nix b/pkgs/tools/security/sudo-rs/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    "env::tests::test_environment_variable_filtering"
> +    "su::context::tests::invalid_shell"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A memory safe implementation of sudo and su.";
> +    homepage = "https://github.com/memorysafety/sudo-rs";
> +    changelog = "${meta.homepage}/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/memorysafety/sudo-rs/releases/tag/v${version}";
```

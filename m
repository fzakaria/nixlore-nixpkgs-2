From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.disnake: init at 2.10.1
Date: Wed, 04 Dec 2024 11:37:57 +0000
Message-ID: <244121.rc1869313867@nixpkgs.nixlore.dev>
In-Reply-To: <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
References: <244121@nixpkgs.nixlore.dev> <244121.patch.a60cefa0568f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244121#discussion_r1869313867
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An API wrapper for Discord written in Python";
> +    homepage = "https://disnake.dev/";
> +    changelog = "https://github.com/DisnakeDev/disnake/blob/v${version}/docs/whats_new.rst";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ infinidoge ];

```suggestion
  meta = {
    description = "API wrapper for Discord written in Python";
    homepage = "https://disnake.dev/";
    changelog = "https://github.com/DisnakeDev/disnake/blob/v${version}/docs/whats_new.rst";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ infinidoge ];
```

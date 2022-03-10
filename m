From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-cli: init at 3.0.6
Date: Thu, 10 Mar 2022 13:01:46 +0000
Message-ID: <161857.rc823693571@nixpkgs.nixlore.dev>
In-Reply-To: <161857.patch.db80d766bf19@nixpkgs.nixlore.dev>
References: <161857@nixpkgs.nixlore.dev> <161857.patch.db80d766bf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161857#discussion_r823693571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/terminus-cli/default.nix b/pkgs/development/php-packages/terminus-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ unzip ]}
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A standalone utility for performing operations on the Pantheon Platform";
> +    homepage = "https://pantheon.io/docs/terminus";
> +    changelog = "https://github.com/pantheon-systems/terminus/blob/3.x/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/pantheon-systems/terminus/blob/HEAD/CHANGELOG.md";
```

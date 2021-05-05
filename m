From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:40:03 +0000
Message-ID: <121780.rc626490289@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.73e17a35945c@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.73e17a35945c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626490289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeitgeist/default.nix b/pkgs/development/libraries/zeitgeist/default.nix
> @@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "A service which logs the users’s activities and events";
>      homepage = "https://zeitgeist.freedesktop.org/";
> -    maintainers = with maintainers; [ lethalman worldofpeace ];
> +    maintainers = with maintainers; [ lethalman ];

```suggestion
    maintainers = teams.freedesktop.members ++ (with maintainers; [ lethalman ]);
```

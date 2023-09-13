From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Wed, 13 Sep 2023 02:40:29 +0000
Message-ID: <253548.rc1323866548@nixpkgs.nixlore.dev>
In-Reply-To: <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323866548
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "rimgo";
> +  version = "1.2.0";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = pname;
> +    repo = pname;

```suggestion
    owner = "rimgo";
    repo = "rimgo";
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hosts-bl: init at 0-unstable-2024-11-17
Date: Wed, 27 Nov 2024 21:22:28 +0000
Message-ID: <245669.rc1861258615@nixpkgs.nixlore.dev>
In-Reply-To: <245669.patch.bd7a4f185b68@nixpkgs.nixlore.dev>
References: <245669@nixpkgs.nixlore.dev> <245669.patch.bd7a4f185b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245669#discussion_r1861258615
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hosts-bl/package.nix b/pkgs/by-name/ho/hosts-bl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "Hosts-BL";
> +  version = "0-unstable-2024-11-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "ScriptTiger";
> +    repo = pname;

```suggestion
    repo = "Hosts-BL";
```
#277994

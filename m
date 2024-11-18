From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haraka: init at 3.0.2
Date: Mon, 18 Nov 2024 13:33:14 +0000
Message-ID: <251994.rc1846591312@nixpkgs.nixlore.dev>
In-Reply-To: <251994.patch.52dd08467afd@nixpkgs.nixlore.dev>
References: <251994@nixpkgs.nixlore.dev> <251994.patch.52dd08467afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251994#discussion_r1846591312
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haraka/package.nix b/pkgs/by-name/ha/haraka/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  nativeBuildInputs = [
> +    python3
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fast, highly extensible, and event driven SMTP server";

```suggestion
    description = "Fast, highly extensible, and event driven SMTP server";
```

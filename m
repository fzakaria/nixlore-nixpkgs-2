From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] api-linter: init at 1.54.1
Date: Sun, 23 Jul 2023 11:36:50 +0000
Message-ID: <245009.rc1271431291@nixpkgs.nixlore.dev>
In-Reply-To: <245009.patch.478e0e9e4a58@nixpkgs.nixlore.dev>
References: <245009@nixpkgs.nixlore.dev> <245009.patch.478e0e9e4a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245009#discussion_r1271431291
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/api-linter/default.nix b/pkgs/development/tools/api-linter/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "api-linter";
> +  version = "1.54.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = pname;

```suggestion
    repo = "api-linter";
```

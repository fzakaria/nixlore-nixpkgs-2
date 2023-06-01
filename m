From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-oauth: init at 0.7.0
Date: Thu, 01 Jun 2023 20:38:05 +0000
Message-ID: <235073.rc1213655223@nixpkgs.nixlore.dev>
In-Reply-To: <235073.patch.14b416b2fe47@nixpkgs.nixlore.dev>
References: <235073@nixpkgs.nixlore.dev> <235073.patch.14b416b2fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235073#discussion_r1213655223
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-oauth/default.nix b/pkgs/applications/version-management/git-credential-oauth/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "git-credential-oauth";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hickford";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "017bd47edc0dd3057323d8b9ccca008b7ebca7aedf6862b1ebca5e54f5a62496";

```suggestion
    hash = "sha256-f12PgTtfs/S9RI8+QFROkNqccRWeIW1/YkynqvKJc7I=";
```

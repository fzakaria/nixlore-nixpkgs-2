From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-oauth: init at 0.7.0
Date: Thu, 01 Jun 2023 20:38:14 +0000
Message-ID: <235073.rc1213655343@nixpkgs.nixlore.dev>
In-Reply-To: <235073.patch.14b416b2fe47@nixpkgs.nixlore.dev>
References: <235073@nixpkgs.nixlore.dev> <235073.patch.14b416b2fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235073#discussion_r1213655343
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-oauth/default.nix b/pkgs/applications/version-management/git-credential-oauth/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hickford";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "017bd47edc0dd3057323d8b9ccca008b7ebca7aedf6862b1ebca5e54f5a62496";
> +  };
> +
> +  vendorHash = "sha256-B6BlVnUX4XLT+9EpL63Ht4S8Wo84RsmY99CL+srQfpw=";

```suggestion
  vendorHash = "sha256-9X7ti3NR5MKK0MpiyTOTO+EtdMuu4/TW/diHq9FjSHY=";
```

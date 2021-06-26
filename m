From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manuals: Describe how to link NixOS tests from packages
Date: Sat, 26 Jun 2021 17:06:11 +0000
Message-ID: <128153.rc659193197@nixpkgs.nixlore.dev>
In-Reply-To: <128153.patch.fe5f3f65e23f@nixpkgs.nixlore.dev>
References: <128153@nixpkgs.nixlore.dev> <128153.patch.fe5f3f65e23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128153#discussion_r659193197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -602,3 +608,23 @@ Here are examples of package tests:
> [...]
> +stdenv.mkDerivation {
> +  …
> +
> +  passthru.tests = {
> +    nginx = nixosTests.nginx;
> +  };
> +
> +  …

```suggestion
  ...
```

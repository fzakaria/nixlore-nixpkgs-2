From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: init at 11.5.0
Date: Thu, 12 Oct 2023 12:05:24 +0000
Message-ID: <260246.rc1356715028@nixpkgs.nixlore.dev>
In-Reply-To: <260246.patch.e51dee59de94@nixpkgs.nixlore.dev>
References: <260246@nixpkgs.nixlore.dev> <260246.patch.e51dee59de94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260246#discussion_r1356715028
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -1,5 +1,6 @@
>  { pname
>  , version
> +, pversion ? version

```suggestion
, packageVersion ? version
```

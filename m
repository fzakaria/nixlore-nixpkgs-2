From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:17:14 +0000
Message-ID: <255781.rc1329116455@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.7f52d4e92ecf@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.7f52d4e92ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329116455
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -36,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>  
>    BTM_GENERATE = true;
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = bottom;
> +    version = "bottom ${version}";

```suggestion
```

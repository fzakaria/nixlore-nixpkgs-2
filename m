From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Thu, 22 Apr 2021 00:27:40 +0000
Message-ID: <120084.rc617980409@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.4196c2952413@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.4196c2952413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r617980409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14909,6 +14909,8 @@ in
>  
>    hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
>  
> +  hunter = callPackage ../applications/misc/hunter { inherit (darwin.apple_sdk.frameworks) CoreServices IOKit Security; };

```suggestion
  hunter = callPackage ../applications/misc/hunter {
    inherit (darwin.apple_sdk.frameworks) CoreServices IOKit Security;
  };
```

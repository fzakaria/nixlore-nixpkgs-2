From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax: init at 20201030
Date: Thu, 03 Dec 2020 16:51:55 +0000
Message-ID: <105802.rc535405902@nixpkgs.nixlore.dev>
In-Reply-To: <105802.patch.02362007aa75@nixpkgs.nixlore.dev>
References: <105802@nixpkgs.nixlore.dev> <105802.patch.02362007aa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105802#discussion_r535405902
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3542,6 +3542,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  pax = callPackage ../tools/archivers/pax {};

```suggestion
  pax = callPackage ../tools/archivers/pax { };
```

style nitpick

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 08:34:59 +0000
Message-ID: <231951.rc1378521491@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.6bc656bda3fa@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.6bc656bda3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378521491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -112,6 +115,7 @@ in {
>    redox         = filterDoubles predicates.isRedox;
>    windows       = filterDoubles predicates.isWindows;
>    genode        = filterDoubles predicates.isGenode;
> +  uefi          = filterDoubles predicates.isEfiEnvironment;

```suggestion
  uefi          = filterDoubles predicates.isUefi;
```

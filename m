From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: 1.5.11 -> 1.6-beta-1
Date: Tue, 01 Nov 2022 16:24:38 +0000
Message-ID: <194059.rc1010632482@nixpkgs.nixlore.dev>
In-Reply-To: <194059.patch.a6e8bd09f38f@nixpkgs.nixlore.dev>
References: <194059@nixpkgs.nixlore.dev> <194059.patch.a6e8bd09f38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194059#discussion_r1010632482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -39,7 +39,7 @@ let
>      patchPhase = ''

```suggestion
    postPatch = ''
```

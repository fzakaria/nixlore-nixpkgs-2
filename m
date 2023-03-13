From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please: 0.5.3 -> 0.5.4
Date: Mon, 13 Mar 2023 03:47:42 +0000
Message-ID: <220802.rc1133418514@nixpkgs.nixlore.dev>
In-Reply-To: <220802.patch.c78a121316ab@nixpkgs.nixlore.dev>
References: <220802@nixpkgs.nixlore.dev> <220802.patch.c78a121316ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220802#discussion_r1133418514
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/please/default.nix b/pkgs/tools/security/please/default.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "please";

I believe Repology uses the pname
```suggestion
  pname = "pleaser";
```

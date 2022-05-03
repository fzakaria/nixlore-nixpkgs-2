From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwe: rename to greenwithenvy, 0.15.4 -> 0.15.5
Date: Tue, 03 May 2022 13:07:32 +0000
Message-ID: <167562.rc863753521@nixpkgs.nixlore.dev>
In-Reply-To: <167562.patch.eaf4ef3acd24@nixpkgs.nixlore.dev>
References: <167562@nixpkgs.nixlore.dev> <167562.patch.eaf4ef3acd24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167562#discussion_r863753521
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/greenwithenvy/default.nix b/pkgs/tools/misc/greenwithenvy/default.nix
> @@ -1,6 +1,8 @@
>  { lib
>  , stdenv
>  , fetchFromGitLab
> +, testVersion

```suggestion
, testers
```

this was renamed https://github.com/NixOS/nixpkgs/commit/f1c7f19e49190cf58041908f9c194431e2513688

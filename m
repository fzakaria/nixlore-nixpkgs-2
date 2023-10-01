From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_2.2.0_=E2=86=92_3.0.0?=
Date: Sun, 01 Oct 2023 23:01:54 +0000
Message-ID: <258420.rc1342199711@nixpkgs.nixlore.dev>
In-Reply-To: <258420.patch.41a80a152ef4@nixpkgs.nixlore.dev>
References: <258420@nixpkgs.nixlore.dev> <258420.patch.41a80a152ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258420#discussion_r1342199711
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -1,31 +1,31 @@
> [...]
> -    hash = "sha256-a7C4yHTHPhL5/p1/XsrMA0PnbIzer6FShDiwUMOg69Y=";
> +    hash = "sha256-W/FlHLZYYG/s9NdAqm0OJHlpTZtEG4iaegc4iOnAwWk=";
>    };
>  
> -  npmDepsHash = "sha256-uQ4XoaR3JjvPm8EQ2pnDM+x4zjVn4PEHq7BRqVbvFyw=";
> +  npmDepsHash = "sha256-d1mvC72ugmKLNStoemUr8ISCUYjyo9EDWdWUCD1FMiM=";
>  
>    ESBUILD_BINARY_PATH = "${lib.getExe esbuild'}";

```suggestion
  ESBUILD_BINARY_PATH = lib.getExe esbuild';
```
Nit from https://github.com/NixOS/nixpkgs/pull/231904#discussion_r1200980641

From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Sun, 09 Aug 2020 12:08:14 +0000
Message-ID: <95002.rc467575858@nixpkgs.nixlore.dev>
In-Reply-To: <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev> <95002.patch.0ca7065ca7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#discussion_r467575858
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -8,30 +8,31 @@ with lib;
> [...]
> -      sha256 = "0mgmnazgr19hnd03xcrv7d932j6dpz88nhhx008b0lv4bah9mqm0";
> +      url = "https://code.qt.io/clang/llvm-project.git";
> +      rev = "f7b8eaf78eda7b8ff6f1a3b3ef8d75d74a365b50";
> +      sha256 = "1881xb0saaa0p1v0rf0bifs3zhlzv60bsn259s3hx6q2b6b53inn";
>      };
> -    unpackPhase = "";
> +    unpackPhase = "";
> +    postUnpack = "sourceRoot+=/clang";

clang is now in a subdirectory of the repository

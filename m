From: "abiosoft" <abiosoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Fri, 01 Jul 2022 12:36:28 +0000
Message-ID: <179522.rc911924065@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc911921687@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc911921687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911924065
X-GitHub-Login: abiosoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,66 @@
> [...]
>  , fetchFromGitHub
>  , installShellFiles
>  , lima
>  , makeWrapper
> +, qemu
> +, testers
> +, colima
> +, runCommand

looks more like forgotten debug lines

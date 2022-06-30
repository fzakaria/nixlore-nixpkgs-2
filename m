From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Thu, 30 Jun 2022 19:47:05 +0000
Message-ID: <179522.rc911392122@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc909396172@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc909396172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911392122
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -2,8 +2,12 @@
>  , buildGo118Module
>  , fetchFromGitHub
>  , installShellFiles
> -, lima
> +, lima-unwrapped

@06kellyjac This is not needed anymore since we fixed it upstream:smiley:.

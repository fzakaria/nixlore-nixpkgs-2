From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] header-file-mode: unstable-2022-04-19 -> unstable-2022-05-13
Date: Fri, 13 May 2022 08:37:45 +0000
Message-ID: <172763.rc872140137@nixpkgs.nixlore.dev>
In-Reply-To: <172763.rc872133716@nixpkgs.nixlore.dev>
References: <172763@nixpkgs.nixlore.dev> <172763.rc872133716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172763#discussion_r872140137
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
> @@ -5,13 +5,13 @@
>  
>  trivialBuild {
>    pname = "header-file-mode";
> -  version = "unstable-2022-04-19";
> +  version = "unstable-2022-05-13";
>  
>    src = fetchFromGitHub {

I suppose I could, but the upstream package appears to be unmaintained, so I thought I would take over maintaining it in my fork.

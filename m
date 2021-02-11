From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jrnl: 1.9.8 -> 2.7
Date: Thu, 11 Feb 2021 15:50:57 +0000
Message-ID: <112684.rc574611918@nixpkgs.nixlore.dev>
In-Reply-To: <112684.rc574127232@nixpkgs.nixlore.dev>
References: <112684@nixpkgs.nixlore.dev> <112684.rc574127232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112684#discussion_r574611918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jrnl/default.nix b/pkgs/applications/misc/jrnl/default.nix
> @@ -1,30 +1,44 @@
>  { lib
> +, fetchFromGitHub
>  , python3
>  }:
>  
>  with python3.pkgs;

Changed. Thanks for the feedback.

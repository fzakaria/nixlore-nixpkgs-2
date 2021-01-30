From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Sat, 30 Jan 2021 01:28:54 +0000
Message-ID: <111216.rc567175074@nixpkgs.nixlore.dev>
In-Reply-To: <111216.patch.507b96eb3090@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev> <111216.patch.507b96eb3090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#discussion_r567175074
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +  version = "p5.9.20210124.0";
>  
>    src = fetchFromGitHub {
>      owner = "universal-ctags";
>      repo = "ctags";
> -    rev = "920e7910146915e5cae367bc9f135ffd8b042042";
> +    rev = version;
>      sha256 = "14n3ix77rkhq6vq6kspmgjrmm0kg0f8cxikyqdq281sbnfq8bajn";

It doesn't seem ok that I changed the version without changing sha256 sum and everything worked.

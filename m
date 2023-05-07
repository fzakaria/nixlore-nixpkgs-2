From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptomator: 1.6.14 -> 1.8.0
Date: Sun, 07 May 2023 17:45:16 +0000
Message-ID: <229950.rc1186890180@nixpkgs.nixlore.dev>
In-Reply-To: <229950.rc1185810520@nixpkgs.nixlore.dev>
References: <229950@nixpkgs.nixlore.dev> <229950.rc1185810520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229950#discussion_r1186890180
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "1.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "cryptomator";
>      repo = "cryptomator";
>      rev = version;
> -    sha256 = "sha256-ArOYL3xj2HiXXu1Bymd5mciMsmikCDvxr5M3LMqZgYA=";
> +    sha256 = "sha256-2nCaSL7OlS9f+PZPh0YiMvnjOaAqlQimkKWDSjSP+bQ=";

@discite I suggest to [rebase](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) and drop all but the first commit.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cmake-language-server:_unstable-2023-01-08_?= =?utf-8?q?=E2=86=92_0.1.7?=
Date: Sat, 11 Mar 2023 07:37:00 +0000
Message-ID: <220558.rc1133047742@nixpkgs.nixlore.dev>
In-Reply-To: <220558.patch.fed7a0cea317@nixpkgs.nixlore.dev>
References: <220558@nixpkgs.nixlore.dev> <220558.patch.fed7a0cea317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220558#discussion_r1133047742
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
> @@ -11,17 +11,17 @@
> [...]
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "regen100";
> -    repo = pname;
> -    rev = "60c376a5fda29835060687569cb212350a292116";
> -    hash = "sha256-vNG43sZy2wMetY5mbgxIoei5jCCj1f8vWiovWtwzbPc=";
> +    repo = "cmake-language-server";

```suggestion
    repo = pname;
```

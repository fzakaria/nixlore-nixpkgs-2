From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nil: 2023-03-11 -> 2023-04-03
Date: Tue, 04 Apr 2023 06:52:20 +0000
Message-ID: <224522.rc1156806069@nixpkgs.nixlore.dev>
In-Reply-To: <224522.patch.941a35b7ea16@nixpkgs.nixlore.dev>
References: <224522@nixpkgs.nixlore.dev> <224522.patch.941a35b7ea16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224522#discussion_r1156806069
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nil/default.nix b/pkgs/development/tools/language-servers/nil/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    pname = "nil";
> -  version = "2023-03-11";
> +  version = "2023-04-03";
>  
>    src = fetchFromGitHub {
>      owner = "oxalica";
>      repo = pname;
>      rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
It seems to be encouraged to use `refs/tags/` for tags recently.

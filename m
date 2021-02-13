From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:04:01 +0000
Message-ID: <112972.rc575632014@nixpkgs.nixlore.dev>
In-Reply-To: <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575632014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -1,31 +1,48 @@
> [...]
>    disabled = isPy27;
>  
>    src = fetchFromGitHub {
>      owner = "azlux";
>      repo = "pymumble";
> -    rev = "1dd6d6d4df2fdef33202f17e2acf3ba9678a5737";
> -    sha256 = "1r1sch8xrpbzffsb72lhp5xjr3ac3xb599n44vsfmaam3xklz6vz";
> +    rev = "1.5";

```suggestion
    rev = version;
```

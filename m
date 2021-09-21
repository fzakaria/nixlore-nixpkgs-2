From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: unstable-2021-04-15 -> 2.2.1
Date: Tue, 21 Sep 2021 03:59:19 +0000
Message-ID: <138750.rc712677908@nixpkgs.nixlore.dev>
In-Reply-To: <138750.patch.0c5c9f42f7f3@nixpkgs.nixlore.dev>
References: <138750@nixpkgs.nixlore.dev> <138750.patch.0c5c9f42f7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138750#discussion_r712677908
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -1,45 +1,22 @@
> [...]
> +    sha256 = "087w7fsc4vd4sjz8ww6q71b108yhz94ydr76d99rhlmcqsq7fihs";
>    };
>  
>    # Wants to open a sqlite database, access the internet, etc
>    doCheck = false;
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = [
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: refactor and fix
Date: Tue, 08 Feb 2022 20:58:56 +0000
Message-ID: <158704.rc802052805@nixpkgs.nixlore.dev>
In-Reply-To: <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
References: <158704@nixpkgs.nixlore.dev> <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158704#discussion_r802052805
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -33,10 +28,10 @@ buildPythonApplication rec {
>      sha256 = "sha256-zHty7lTra6yab9d0q3EqsPG3F+lrnZL6PjQAbL1A2NY=";
>    };
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with py.pkgs; [

```suggestion
  propagatedBuildInputs = with python.pkgs; [
```

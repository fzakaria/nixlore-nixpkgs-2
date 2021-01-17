From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theHarvester: 3.1 -> 3.2.2
Date: Sun, 17 Jan 2021 23:37:23 +0000
Message-ID: <109667.rc559256762@nixpkgs.nixlore.dev>
In-Reply-To: <109667.patch.0bd552d791e0@nixpkgs.nixlore.dev>
References: <109667@nixpkgs.nixlore.dev> <109667.patch.0bd552d791e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109667#discussion_r559256762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
> @@ -12,8 +15,26 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    propagatedBuildInputs = with python3.pkgs; [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```

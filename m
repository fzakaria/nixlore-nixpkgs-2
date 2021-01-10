From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.1.7 -> 2.1.17
Date: Sun, 10 Jan 2021 14:35:00 +0000
Message-ID: <108911.rc554576127@nixpkgs.nixlore.dev>
In-Reply-To: <108911.rc554521625@nixpkgs.nixlore.dev>
References: <108911@nixpkgs.nixlore.dev> <108911.rc554521625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108911#discussion_r554576127
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -51,7 +51,6 @@ with py.pkgs; buildPythonApplication rec {
>  
>    propagatedBuildInputs = [
>      bcdoc
> -    botocore

Yeah. I'm fairly certain this is not needed because there isn't a botocore >= 2 package yet:
https://search.nixos.org/packages?channel=unstable&from=0&size=30&sort=relevance&query=botocore

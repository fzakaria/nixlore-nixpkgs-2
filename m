From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.1.7 -> 2.1.17
Date: Sun, 10 Jan 2021 06:54:16 +0000
Message-ID: <108911.rc554521625@nixpkgs.nixlore.dev>
In-Reply-To: <108911.patch.d05e7e6cc466@nixpkgs.nixlore.dev>
References: <108911@nixpkgs.nixlore.dev> <108911.patch.d05e7e6cc466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108911#discussion_r554521625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -51,7 +51,6 @@ with py.pkgs; buildPythonApplication rec {
>  
>    propagatedBuildInputs = [
>      bcdoc
> -    botocore

You sure this is intended?

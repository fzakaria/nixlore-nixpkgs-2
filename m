From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.1.7 -> 2.1.17
Date: Wed, 13 Jan 2021 06:39:12 +0000
Message-ID: <108911.rc556292752@nixpkgs.nixlore.dev>
In-Reply-To: <108911.rc554521625@nixpkgs.nixlore.dev>
References: <108911@nixpkgs.nixlore.dev> <108911.rc554521625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108911#discussion_r556292752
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

It _is_ a required package, so it should be left in IMO.
https://github.com/aws/aws-cli/blob/f7da416ba174be85c488eca90e56237b6d3305a0/setup.py#L27

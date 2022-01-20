From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukut: init at 0.11
Date: Thu, 20 Jan 2022 04:42:20 +0000
Message-ID: <155783.rc788345853@nixpkgs.nixlore.dev>
In-Reply-To: <155783.patch.7e1ed18419f1@nixpkgs.nixlore.dev>
References: <155783@nixpkgs.nixlore.dev> <155783.patch.7e1ed18419f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155783#discussion_r788345853
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bukut/default.nix b/pkgs/applications/misc/bukut/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +with python3.pkgs; buildPythonApplication rec {
> +  version = "0.11";
> +  pname = "bukut";

```suggestion
  pname = "bukut";
  version = "0.11";
```

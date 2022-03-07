From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 20:20:48 +0000
Message-ID: <162538.rc821071370@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc821058980@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc821058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r821071370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotstatuschecker/default.nix b/pkgs/development/python-modules/robotstatuschecker/default.nix
> @@ -8,7 +8,7 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "robotframework";
>      repo = "statuschecker";
> -    rev = version;
> +    rev = "refs/tags/v${version}";

not sure, I just used the bigger hammer, as that's the link in the release info

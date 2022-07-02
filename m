From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: refactor derivation
Date: Sat, 02 Jul 2022 02:33:44 +0000
Message-ID: <179747.rc912309714@nixpkgs.nixlore.dev>
In-Reply-To: <179747.rc911577316@nixpkgs.nixlore.dev>
References: <179747@nixpkgs.nixlore.dev> <179747.rc911577316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179747#discussion_r912309714
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
> @@ -1,22 +1,26 @@
> [...]
>    inherit (python3Packages) buildPythonApplication docutils pygobject3;
> +in
> +buildPythonApplication rec {
>    pname = "arandr";
>    version = "0.1.10";
> -  name = "${pname}-${version}";
> -in buildPythonApplication rec {
> -  inherit pname version;

ack, I misread the original comment, sorry. Then there is nothing much to be done here and this change is an improvement either way

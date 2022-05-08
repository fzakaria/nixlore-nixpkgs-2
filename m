From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.332.2 -> 2.332.3
Date: Sun, 08 May 2022 13:03:48 +0000
Message-ID: <171550.rc867488523@nixpkgs.nixlore.dev>
In-Reply-To: <171550.patch.fb7b4d044e56@nixpkgs.nixlore.dev>
References: <171550@nixpkgs.nixlore.dev> <171550.patch.fb7b4d044e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171550#discussion_r867488523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jenkins";
> -  version = "2.332.2";
> +  version = "2.332.3";
>  
>    src = fetchurl {
>      url = "http://get.jenkins.io/war-stable/${version}/jenkins.war";

Please use https.

From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 2.8.0 -> 2.8.1
Date: Sat, 06 Jun 2020 23:16:43 +0000
Message-ID: <89704.rc436307966@nixpkgs.nixlore.dev>
In-Reply-To: <89704.rc436307754@nixpkgs.nixlore.dev>
References: <89704@nixpkgs.nixlore.dev> <89704.rc436307754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89704#discussion_r436307966
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/worker.nix b/pkgs/development/python-modules/buildbot/worker.nix
> @@ -3,11 +3,11 @@
>  
>  buildPythonPackage (rec {
>    pname = "buildbot-worker";
> -  version = "2.8.0";
> +  version = "2.8.1";

I guess so. I don't think it is as important here because there is not as tight a coupling between the master and worker as there is between the master and its plugins.

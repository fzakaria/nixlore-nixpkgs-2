From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 12:09:48 +0000
Message-ID: <192649.rc990018047@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc989990371@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc989990371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r990018047
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchzip, adoptopenjdk-jre-openj9-bin-11, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "apache-directory-server";

Thank you for the suggestion. From my understanding, `pname` will ignore the version field in the full package name. Why is this desired in this case?

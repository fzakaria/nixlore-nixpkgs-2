From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init backgroundremover at 0.2.1
Date: Thu, 11 May 2023 17:22:57 +0000
Message-ID: <231295.rc1191486580@nixpkgs.nixlore.dev>
In-Reply-To: <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
References: <231295@nixpkgs.nixlore.dev> <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295#discussion_r1191486580
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commandlines/default.nix b/pkgs/development/python-modules/commandlines/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage, fetchPypi, lib }:
> +buildPythonPackage rec {
> +  pname = "commandlines";
> +  name = pname;
> +  version = "0.4.1";
> +
> +  meta = with lib; {

meta is the last thing

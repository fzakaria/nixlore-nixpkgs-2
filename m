From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bada-bib: 0.5.1 -> 0.6.0
Date: Tue, 15 Mar 2022 13:03:09 +0000
Message-ID: <164255.rc826946700@nixpkgs.nixlore.dev>
In-Reply-To: <164255.rc826945293@nixpkgs.nixlore.dev>
References: <164255@nixpkgs.nixlore.dev> <164255.rc826945293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164255#discussion_r826946700
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/bada-bib/default.nix b/pkgs/applications/science/misc/bada-bib/default.nix
> @@ -52,7 +52,6 @@ python3Packages.buildPythonApplication rec {
>    pythonPath = with python3Packages; [
>      bibtexparser
>      pygobject3
> -    watchgod

Upstream doesn’t use watchgod anymore and instead uses the functionality that’s built-in in GTK/GLib

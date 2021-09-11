From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Sat, 11 Sep 2021 22:43:26 +0000
Message-ID: <135543.rc706700116@nixpkgs.nixlore.dev>
In-Reply-To: <135543.rc706616163@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev> <135543.rc706616163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543#discussion_r706700116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -22,18 +23,27 @@ python2Packages.buildPythonApplication rec {
>      appdirs

Python2 should be removed from as much as possible because we no longer maintain it and don't even check for breakages when updating libraries.

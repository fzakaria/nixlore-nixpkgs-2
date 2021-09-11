From: "ostylk" <ostylk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Sat, 11 Sep 2021 22:36:29 +0000
Message-ID: <135543.rc706699477@nixpkgs.nixlore.dev>
In-Reply-To: <135543.rc706616163@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev> <135543.rc706616163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543#discussion_r706699477
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -22,18 +23,27 @@ python2Packages.buildPythonApplication rec {
>      appdirs

No, Mailpile does not support Python 3 ([they are planning it since 2013](https://github.com/mailpile/Mailpile/issues/160)). This "updated" version is from 2019 (last release on GitHub) so there is also no Python 3 support.

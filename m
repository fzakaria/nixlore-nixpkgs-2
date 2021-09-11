From: "ostylk" <ostylk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Sat, 11 Sep 2021 22:39:48 +0000
Message-ID: <135543.rc706699798@nixpkgs.nixlore.dev>
In-Reply-To: <135543.rc706616163@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev> <135543.rc706616163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543#discussion_r706699798
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -22,18 +23,27 @@ python2Packages.buildPythonApplication rec {
>      appdirs

I found a similar pull request updating Mailpile (https://github.com/NixOS/nixpkgs/pull/97274). However, the last pull request does not work anymore because of the `fasteners` library. So when this is merged, the old PR can be closed.
Also it seems like you already asked whether Python 3 support is possible one year ago :D

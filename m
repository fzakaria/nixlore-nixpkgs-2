From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Tue, 09 Aug 2022 13:44:45 +0000
Message-ID: <179822.rc941360481@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.0fa32a823d85@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.0fa32a823d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r941360481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/102.nix b/pkgs/development/interpreters/spidermonkey/102.nix
> @@ -0,0 +1,4 @@
> +import ./common.nix {
> +  version = "102.0";

102.1.0 may have been released according to https://discourse.gnome.org/t/gnome-43-to-depend-on-spidermonkey-102/10658.

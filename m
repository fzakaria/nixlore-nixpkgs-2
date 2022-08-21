From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:44:52 +0000
Message-ID: <186689.rc950765908@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749689@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950765908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,138 @@
> [...]
> +, pyqt6-sip
> +, pyqt-builder
> +, qt6Packages
> +, withConnectivity ? false
> +, withMultimedia ? false
> +, withWebKit ? false
> +, withWebSockets ? false
> +, withLocation ? false

> Do I need to remove them from the 5.x package?

Thats a topic for another PR.



> Looks like have to keep `withWebEngine` off by default - see the 5.x version:

The comment is only there because of the issue I described earlier. Also only adding a comment is not that great because it can be easily missed when using the package or in a review.

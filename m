From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: init at 3.4.1
Date: Mon, 13 Jul 2020 18:13:43 +0000
Message-ID: <92286.c657712570@nixpkgs.nixlore.dev>
In-Reply-To: <92286@nixpkgs.nixlore.dev>
References: <92286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92286#issuecomment-657712570
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ktor That's a recurring problem, and unfortunately appimageTools doesn't account for desktop files. You can follow the workaround used by e.g. the irccloud package:

https://github.com/NixOS/nixpkgs/blob/dda3d9dc1242c5fd2100236f517f3e52dd551db1/pkgs/applications/networking/irc/irccloud/default.nix#L13-L29
